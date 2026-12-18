using UnityEngine;
using UnityEngine.UI;

namespace UFE3D
{
    /// <summary>
    /// Represents the configuration settings for a Canvas Scaler in Unity.
    /// This class holds various properties that define how the canvas scales
    /// based on screen resolution and DPI settings.
    /// </summary>
    [System.Serializable]
    public class CanvasScalerInformation
    {
        /// <summary>
        /// The default DPI for sprites.
        /// </summary>
        public float defaultSpriteDPI = 96f;

        /// <summary>
        /// The fallback DPI used when the screen DPI is not available.
        /// </summary>
        public float fallbackScreenDPI = 96f;

        /// <summary>
        /// The value used to determine whether to match width or height.
        /// </summary>
        public float matchWidthOrHeight = 0f;

        /// <summary>
        /// The physical unit used for scaling.
        /// </summary>
        public CanvasScaler.Unit physicalUnit = CanvasScaler.Unit.Points;

        /// <summary>
        /// The number of pixels per unit for the reference resolution.
        /// </summary>
        public float referencePixelsPerUnit = 100f;

        /// <summary>
        /// The reference resolution for the canvas.
        /// </summary>
        public Vector2 referenceResolution = new Vector2(1920f, 1080f);

        /// <summary>
        /// The scale factor applied to the canvas.
        /// </summary>
        public float scaleFactor = 1f;

        /// <summary>
        /// The mode used to match the screen size.
        /// </summary>
        public CanvasScaler.ScreenMatchMode screenMatchMode = CanvasScaler.ScreenMatchMode.MatchWidthOrHeight;

        /// <summary>
        /// The scaling mode for the canvas.
        /// </summary>
        public CanvasScaler.ScaleMode scaleMode = CanvasScaler.ScaleMode.ConstantPixelSize;

        //---------------------------------------------------------------------------------------------------------
        // We use comment the next line because we use a "Screen Space - Overlay" canvas
        // and the "dynamicPixelsPerUnit" property is only used in "World Space" Canvas.
        //---------------------------------------------------------------------------------------------------------
        //public float dynamicPixelsPerUnit = 100f;
    }
}