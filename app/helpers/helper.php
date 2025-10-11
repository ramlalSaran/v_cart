<?php

use Illuminate\Support\Facades\Storage;


if (!function_exists('uploadImage')) {
    function uploadImage($image, $folder)
    {
        if (!$image || !$image->isValid()) {
            return null;
        }
        $hashedName = hash_file('sha256', $image->getRealPath()) . '.' . $image->getClientOriginalExtension();
        $path = $image->storeAs($folder, $hashedName, 'public');
        return $path;
    }
}

if(!function_exists('updateimage')){
    function updateimage($newImage, $oldImagePath, $folder)
    {
        if ($newImage && $newImage->isValid()) {
            if ($oldImagePath && Storage::disk('public')->exists($oldImagePath)) {
                Storage::disk('public')->delete($oldImagePath);
            }
           
            return uploadImage($newImage, $folder);
        }
        return $oldImagePath;
    }
}




?>