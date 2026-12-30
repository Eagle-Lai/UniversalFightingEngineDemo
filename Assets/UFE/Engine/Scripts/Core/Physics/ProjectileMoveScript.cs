using FPLibrary;
using System.Collections.Generic;
using UFENetcode;
using UnityEngine;

namespace UFE3D
{
    public class ProjectileMoveScript : UFEBehaviour, UFEInterface
    {
        public ControlsScript opControlsScript { get { return this.myControlsScript.opControlsScript; } }
        public Projectile data;
        public int mirror = -1;
        public ControlsScript myControlsScript;
        public HurtBox[] hurtBoxes;
        public HitBox[] hitBoxes;
        public BlockArea blockableArea;
        public Hit hit;
        public FPTransform fpTransform;

        #region trackable definitions
        [RecordVar] public FPVector fpPos { get { return fpTransform.position; } set { fpTransform.position = value; } }
        [RecordVar] public FPQuaternion fpRot { get { return fpTransform.rotation; } set { fpTransform.rotation = value; } }

        [RecordVar] public Renderer projectileRenderer;
        [RecordVar] public Fix64 isHit = 0;
        [RecordVar] public bool isDestroyed = false;
        [RecordVar] public bool blockableAreaIntersect = false;
        [RecordVar] public int totalHits = 1;
        [RecordVar] public bool onView;
        [RecordVar] public Fix64 verticalForce;
        [RecordVar] public FPVector target;
        [RecordVar] public Fix64 currentRotationAngle;
        [RecordVar] public FPVector directionVector = new FPVector(1, 0, 0);
        [RecordVar] public FPVector movement;
        [RecordVar] public Fix64 spaceBetweenHits = .1;
        [RecordVar] public FPVector relativeSpawnPosition;
        [RecordVar] public Fix64 hitDamageMultiplier = 1;
        [RecordVar] public Fix64 blockDamageMultiplier = 1;
        [RecordVar] public Fix64 hitStunMultiplier = 1;
        [RecordVar] public Fix64 blockStunMultiplier = 1;
        #endregion

        public override void UFEStart()
        {
            isHit = 0;
            isDestroyed = false;
            blockableAreaIntersect = false;

            if (!myControlsScript.projectiles.Contains(this))
            {
                myControlsScript.projectiles.Add(this);
            }

            if (mirror == 1) directionVector.x = -1;


            // If not using gravity, use direction and speed
            Fix64 angleRad = (Fix64)data.directionAngle / 180 * FPMath.Pi;
            movement = ((FPMath.Sin(angleRad) * FPVector.up) + (FPMath.Cos(angleRad) * directionVector)) * data.speed;

            // if gravity is applied, use regular force values
            verticalForce = data.forceApplied.y;

            currentRotationAngle = 0;

            // Create Hit data
            hit = data.hitInfo;
            totalHits = hit.totalHits;

            if (hit.spaceBetweenHits == Sizes.VerySmall)
            {
                spaceBetweenHits = .1;
            }
            else if (hit.spaceBetweenHits == Sizes.Small)
            {
                spaceBetweenHits = .15;
            }
            else if (hit.spaceBetweenHits == Sizes.Medium)
            {
                spaceBetweenHits = .2;
            }
            else if (hit.spaceBetweenHits == Sizes.High)
            {
                spaceBetweenHits = .3;
            }
            else if (hit.spaceBetweenHits == Sizes.VeryHigh)
            {
                spaceBetweenHits = .4;
            }

            // Create Blockable Area
            blockableArea = new BlockArea();
            blockableArea = data.blockableArea;
            blockableArea.position = fpTransform.position;

            // Create Hit and Hurtboxes
            List<HurtBox> hurtBoxList = new List<HurtBox>();
            List<HitBox> hitBoxList = new List<HitBox>();
            foreach (HurtBox hurtBox in data.hitInfo.hurtBoxes)
            {
                hurtBox.position = fpTransform.position;
                hurtBoxList.Add(hurtBox);

                HitBox hitBox = new HitBox();
                hitBox.shape = hurtBox.shape;
                hitBox._rect = hurtBox._rect;
                hitBox._radius = hurtBox._radius;
                hitBox.position = gameObject.transform;
                hitBox.mappedPosition = hurtBox.position;
                hitBoxList.Add(hitBox);
            }
            hurtBoxes = hurtBoxList.ToArray();
            hitBoxes = hitBoxList.ToArray();

            UpdateRenderer();

            if (data.mirrorOn2PSide && mirror > 0)
            {
                transform.localEulerAngles = new Vector3(transform.localEulerAngles.x, transform.localEulerAngles.y + 180, transform.localEulerAngles.z);
            }

            if (UFE.config.gameplayType != GameplayType._2DFighter)
            {
                movement.x *= -mirror;
                FPVector distance = new FPVector(30, 0, 0);
                distance += movement;
                target = (FPQuaternion.Euler(0, myControlsScript.transform.rotation.eulerAngles.y - 90, 0) * distance) + fpTransform.position;
            }
        }

        public void UpdateRenderer()
        {
            foreach (HurtBox hurtBox in hurtBoxes)
            {
                if (hurtBox.useRenderBounds)
                {
                    Renderer[] rendererList = GetComponentsInChildren<Renderer>();
                    foreach (Renderer childRenderer in rendererList)
                    {
                        projectileRenderer = childRenderer;
                    }
                    if (projectileRenderer == null)
                        Debug.LogWarning("Warning: You are trying to access the projectile's bounds, but it does not have a renderer.");
                }
            }
        }

        public override void UFEOnDestroy()
        {
            isDestroyed = true;
        }

        public bool IsActive()
        {
            if (this != null && !isDestroyed && gameObject.activeInHierarchy)
                return true;

            return false;
        }

        public override void UFEFixedUpdate()
        {
            if (isDestroyed || UFE.freezePhysics) return;

            if (isHit > 0)
            {
                isHit -= UFE.fixedDeltaTime;
                if (isHit < 0) isHit = 0;
                return;
            }

            // Move Projectile
            FPVector newPosition = fpTransform.position;
            switch (data.movementType)
            {
                case ProjectileMovementType.Linear:
                    if (UFE.config.gameplayType == GameplayType._2DFighter)
                    {
                        newPosition += movement * UFE.fixedDeltaTime;
                    }
                    else
                    {
                        newPosition = FPVector.MoveTowards(newPosition, target, movement.x * UFE.fixedDeltaTime);
                        newPosition.y += movement.y * UFE.fixedDeltaTime;
                    }
                    break;
                case ProjectileMovementType.Gravity:
                    verticalForce -= UFE.config._gravity * data.weight * UFE.fixedDeltaTime;

                    if (UFE.config.gameplayType == GameplayType._2DFighter)
                        newPosition.x += data.forceApplied.x * UFE.fixedDeltaTime * -mirror;
                    else
                        newPosition = FPVector.MoveTowards(newPosition, target, data.forceApplied.x * UFE.fixedDeltaTime);

                    newPosition.y += verticalForce * UFE.fixedDeltaTime;
                    break;
                case ProjectileMovementType.Circular:
                    if (data.followCaster)
                    {
                        newPosition = myControlsScript.worldTransform.position + relativeSpawnPosition;
                        newPosition += new FPVector(data.castingOffSet.x * -mirror, data.castingOffSet.y, data.castingOffSet.z);
                    }

                    currentRotationAngle += (mirror < 0 || (mirror > 0 && !data.invertSpinOnP2Side) ? data.spinSpeed : -data.spinSpeed) * UFE.fixedDeltaTime;
                    Fix64 x = FPMath.Sin(currentRotationAngle) * data.spinRadiusX;
                    Fix64 y = FPMath.Cos(currentRotationAngle) * data.spinRadiusY;
                    Fix64 z = FPMath.Cos(currentRotationAngle) * data.spinRadiusZ;
                    newPosition += new FPVector(x, y, z);
                    break;
            }


            // Update fpTransform Position
            fpTransform.position = newPosition;

            // Update Blockable Area Position
            blockableArea.position = newPosition;


            // Update Hit and Hurtbox positions
            int index = 0;
            foreach (HurtBox hurtBox in hurtBoxes)
            {
                hurtBox.position = fpTransform.position;
                hitBoxes[index].mappedPosition = fpTransform.position;
                if (projectileRenderer != null && hurtBox.useRenderBounds)
                {
                    hurtBox.rendererBounds = GetBounds();
                }
                index++;
            }


            // Test out of bounds - stage
            if (UFE.config.gameplayType == GameplayType._2DFighter)
            {
                if (fpTransform.position.x > UFE.config.selectedStage.position.x + (UFE.config.selectedStage.rightBoundary * 1.2)
                || fpTransform.position.x < UFE.config.selectedStage.position.x + (UFE.config.selectedStage.leftBoundary * 1.2))
                {
                    UFE.DestroyGameObject(gameObject);
                    return;
                }
            }


            // Test out of bounds - camera
            Fix64 centerX = (opControlsScript.worldTransform.position.x + myControlsScript.worldTransform.position.x) / 2;
            Fix64 leftCameraBounds = centerX - (UFE.config.cameraOptions._maxDistance / 2) - data.cameraBoundsOffSet;
            Fix64 rightCameraBounds = centerX + (UFE.config.cameraOptions._maxDistance / 2) + data.cameraBoundsOffSet;

            if (fpTransform.position.x < leftCameraBounds || fpTransform.position.x > rightCameraBounds)
            {
                if (data.destroyWhenOffCameraBounds) UFE.DestroyGameObject(gameObject);
                onView = false;
            }
            else
            {
                onView = true;
            }


            // Test collisions
            blockableAreaIntersect = opControlsScript.CheckBlockableAreaContact(blockableArea, mirror > 0);
            if (hit.projectileHit) IsCollidingProjectile(opControlsScript);
            IsCollidingCharacter(opControlsScript);
            foreach (ControlsScript opAssist in opControlsScript.assists)
            {
                if (hit.projectileHit) IsCollidingProjectile(opAssist);
                IsCollidingCharacter(opAssist);
            }


            // Update Unity Transform
            transform.position = fpTransform.position.ToVector();
        }


        public void IsCollidingProjectile(ControlsScript opControlsScript)
        {
            if (isHit > 0) return;

            if (opControlsScript.projectiles.Count > 0)
            {
                foreach (ProjectileMoveScript projectile in opControlsScript.projectiles)
                {
                    if (projectile == null || !projectile.IsActive()) continue;
                    if (projectile.hitBoxes == null) continue;
                    if (projectile.hurtBoxes == null) continue;

                    if (CollisionManager.TestCollision(projectile.hitBoxes, hurtBoxes, HitConfirmType.Hit, projectile.mirror > 0, mirror > 0).Length > 0)
                    {
                        ProjectileHit();
                        projectile.ProjectileHit();
                        break;
                    }
                }
            }
        }

        public void IsCollidingCharacter(ControlsScript opControlsScript)
        {
            if (isHit > 0 || !opControlsScript.GetActive()) return;
            if (myControlsScript.harbor && myControlsScript.harbor.slot == 3 && totalHits <= 0) return;

            FPVector[] collisionVectors = CollisionManager.TestCollision(opControlsScript.HitBoxes.hitBoxes, hurtBoxes, HitConfirmType.Hit, false, mirror > 0);
            if (collisionVectors.Length > 0 && opControlsScript.ValidateHit(hit))
            {
                // Projectiles resolve before MatchManager checks proximity guard. In 3D
                // the guard volume and the hit can first overlap on this same tick.
                // In side-on matches the ink disc can already hit on its first step.
                // Run UFE's normal held-guard and stance checks on that contact.
                bool inkContact = UFE.config.gameplayType == GameplayType._2DFighter &&
                    myControlsScript.harbor && myControlsScript.harbor.slot == 3;
                if ((inkContact || (UFE.config.gameplayType == GameplayType._3DFighter && blockableAreaIntersect)) &&
                    UFE.config.blockOptions.blockType == BlockType.HoldBack &&
                    opControlsScript == this.opControlsScript &&
                    !hit.unblockable && !opControlsScript.isBlocking &&
                    !opControlsScript.blockStunned && opControlsScript.currentSubState != SubStates.Stunned)
                {
                    opControlsScript.CheckBlocking(true);
                }

                // The heavy ink disc can clash twice, but contact with a player consumes it.
                if (myControlsScript.harbor && myControlsScript.harbor.slot == 3) totalHits = 1;
                ProjectileHit();

                if (opControlsScript.currentSubState != SubStates.Stunned && !hit.unblockable && opControlsScript.isBlocking && opControlsScript.TestBlockStances(hit.hitType))
                {
                    opControlsScript.GetHitBlocking(hit, 20, collisionVectors, data.obeyDirectionalHit, myControlsScript, data.gaugeData, blockDamageMultiplier, blockStunMultiplier);

                    if (data.moveLinkOnBlock != null)
                        myControlsScript.CastMove(data.moveLinkOnBlock, true, hit.forceGrounded);

                }
                else if (opControlsScript.potentialParry > 0 && opControlsScript.TestParryStances(hit.hitType))
                {
                    opControlsScript.GetHitParry(hit, 20, collisionVectors, myControlsScript);

                    if (data.moveLinkOnParry != null)
                        myControlsScript.CastMove(data.moveLinkOnParry, true, hit.forceGrounded);

                }
                else
                {
                    if (data.hitEffectsOnHit)
                    {
                        opControlsScript.GetHit(hit, 30, collisionVectors, data.obeyDirectionalHit, myControlsScript, data.gaugeData, hitDamageMultiplier, hitStunMultiplier);
                    }
                    else
                    {
                        opControlsScript.GetHit(hit, 30, new FPVector[0], data.obeyDirectionalHit, myControlsScript, data.gaugeData, hitDamageMultiplier, hitStunMultiplier);
                    }

                    if (data.moveLinkOnHit != null)
                        myControlsScript.CastMove(data.moveLinkOnHit, true, hit.forceGrounded);

                }
            }
        }

        public void ProjectileHit()
        {
            if (data.impactPrefab != null)
            {
                string uniqueId = data.impactPrefab.name + myControlsScript.playerNum.ToString() + UFE.currentFrame;
                GameObject impact = UFE.SpawnGameObject(data.impactPrefab, fpTransform.position.ToVector(), Quaternion.Euler(0, 0, data.directionAngle), Mathf.RoundToInt(data.impactPrefabDuration * UFE.config.fps), false, uniqueId);

                if (data.mirrorOn2PSide && mirror > 0)
                {
                    impact.transform.localEulerAngles = new Vector3(impact.transform.localEulerAngles.x, impact.transform.localEulerAngles.y + 180, impact.transform.localEulerAngles.z);
                }
            }
            totalHits--;
            if (totalHits <= 0) UFE.DestroyGameObject(gameObject);

            isHit = spaceBetweenHits;
        }


        public Rect GetBounds()
        {
            if (projectileRenderer != null)
            {
                return new Rect(projectileRenderer.bounds.min.x,
                                projectileRenderer.bounds.min.y,
                                projectileRenderer.bounds.max.x,
                                projectileRenderer.bounds.max.y);
            }
            else
            {
                // alternative bounds
            }

            return new Rect();
        }

        private void GizmosDrawRectangle(Vector3 topLeft, Vector3 bottomLeft, Vector3 bottomRight, Vector3 topRight)
        {
            Gizmos.DrawLine(topLeft, bottomLeft);
            Gizmos.DrawLine(bottomLeft, bottomRight);
            Gizmos.DrawLine(bottomRight, topRight);
            Gizmos.DrawLine(topRight, topLeft);
        }

        void OnDrawGizmos()
        {
            // HURTBOXES
            foreach (HurtBox hurtBox in hurtBoxes)
            {
                if (hurtBox != null)
                {
                    Gizmos.color = Color.cyan;

                    Vector3 hurtBoxPosition = transform.position;
                    if (UFE.config == null || !UFE.config.detect3D_Hits) hurtBoxPosition.z = -1;

                    if (hurtBox.shape == HitBoxShape.circle)
                    {
                        hurtBoxPosition += new Vector3((float)hurtBox._offSet.x * -mirror, (float)hurtBox._offSet.y, 0);
                        Gizmos.DrawWireSphere(hurtBoxPosition, (float)hurtBox._radius);
                    }
                    else
                    {
                        Vector3 topLeft = new Vector3((float)hurtBox._rect.x * -mirror, (float)hurtBox._rect.y) + hurtBoxPosition;
                        Vector3 topRight = new Vector3((float)(hurtBox._rect.x + hurtBox._rect.width) * -mirror, (float)hurtBox._rect.y) + hurtBoxPosition;
                        Vector3 bottomLeft = new Vector3((float)hurtBox._rect.x * -mirror, (float)(hurtBox._rect.y + hurtBox._rect.height)) + hurtBoxPosition;
                        Vector3 bottomRight = new Vector3((float)(hurtBox._rect.x + hurtBox._rect.width) * -mirror, (float)(hurtBox._rect.y + hurtBox._rect.height)) + hurtBoxPosition;

                        if (hurtBox.useRenderBounds)
                        {
                            topLeft.x = GetBounds().x - (float)(hurtBox._rect.width / 2);
                            topRight.x = GetBounds().width + (float)(hurtBox._rect.width / 2);
                            bottomLeft.x = GetBounds().x - (float)(hurtBox._rect.width / 2);
                            bottomRight.x = GetBounds().width + (float)(hurtBox._rect.width / 2);
                            topLeft.y = GetBounds().height + (float)(hurtBox._rect.height / 2);
                            topRight.y = GetBounds().height + (float)(hurtBox._rect.height / 2);
                            bottomLeft.y = GetBounds().y - (float)(hurtBox._rect.height / 2);
                            bottomRight.y = GetBounds().y - (float)(hurtBox._rect.height / 2);
                        }
                        GizmosDrawRectangle(topLeft, bottomLeft, bottomRight, topRight);
                    }
                }
            }

            // BLOCKBOXES
            if (blockableArea != null)
            {
                Gizmos.color = Color.blue;

                if (!hit.unblockable)
                {
                    Vector3 blockableAreaPosition;
                    blockableAreaPosition = transform.position;
                    if (UFE.config == null || !UFE.config.detect3D_Hits) blockableAreaPosition.z = -1;
                    if (blockableArea.shape == HitBoxShape.circle)
                    {
                        blockableAreaPosition += new Vector3((float)blockableArea._offSet.x * -mirror, (float)blockableArea._offSet.y, 0);
                        Gizmos.DrawWireSphere(blockableAreaPosition, (float)blockableArea._radius);
                    }
                    else
                    {
                        Vector3 topLeft = new Vector3(blockableArea.rect.x * -mirror, blockableArea.rect.y) + blockableAreaPosition;
                        Vector3 topRight = new Vector3((blockableArea.rect.x + blockableArea.rect.width) * -mirror, blockableArea.rect.y) + blockableAreaPosition;
                        Vector3 bottomLeft = new Vector3(blockableArea.rect.x * -mirror, blockableArea.rect.y + blockableArea.rect.height) + blockableAreaPosition;
                        Vector3 bottomRight = new Vector3((blockableArea.rect.x + blockableArea.rect.width) * -mirror, blockableArea.rect.y + blockableArea.rect.height) + blockableAreaPosition;
                        GizmosDrawRectangle(topLeft, bottomLeft, bottomRight, topRight);
                    }
                }
            }
        }
    }
}