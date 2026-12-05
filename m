Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796505365;
	b=bUCjhHtwO+NVr9jX3V9d3cHgDupRRuSQQXGojWnHM0cVNK5Tuc08OfQnuab+lomYaGVp
	 6hbEnwlAkjG8WQQ7nIhmdaAmHFSuTX+8LDMP7x+ABhoGGuFodDq4KaTe/pV9IJRA3BbZg
	 Zrmef4wnSpxrszN7rLO75Po1XjuxNVF310DzTsSGVhYCshtygoszxa8tewgdB428LecB6
	 CE27xQi5UVHfvlkU5V0odsuM8g8WewWj4tATPtP/GcHGJMUqKjv2oEOos83FDh0BfxieW
	 etjitDa/y7k6K5GY3ox3am3OGeTJIA2HnKUJhVfo7S9et79GxLbKPHp8R8aLU8AerJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
	b=g+vWY1NOTaRdnm1qFlPB6rS3y1BABhRPbq58zt2FA+jqeZhdmrpI2ukWMkaX+6ugqObC
	 uSJbB16DuyFIkoSj0+be3rcuUhDfNuaks/GfoiukF3ZwWReIIGv1lFC5DlpvnYvmoo4td
	 CLjX39S9jMuL4fdfckpB2RTjqhoyy/qz6wEuCUEX5u2BXOBdJP2x0yFrDgwIoNkSRyFFe
	 7Q66Y4uXQQGZIwpXQXuzUXxlTbxSnvXYxN4AaUpY0hyjnTjnQ2LdmF+v6cKXQxGYnbqP4
	 m7w8Bl6zSmIAd8Uwd0Ci+AjmMwKu2tl2DzWlzHeVmYqDVEQUqVfLGcmMvfe4vBMgfhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buQP7oY0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE96606A337
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 21:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE96606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buQP7oY0
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ae305e3bd9so3017444a12.0
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 13:16:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796505364; cv=none;
        d=google.com; s=arc-20260327;
        b=cZRJxKuX6RRIDB6fzRu/fn3w3tkWxlCQsghinFOdjZ4jkZhHBmFt5oZrUAqKMZzrYn
         3fOiK2MunnqK8S8NEmu5/ZYKmfZV4sF0QRzves65nzZ2pE1MfxF33FEoKb0wZCCKmvj4
         RGDp5xggI7vX5Cw86YG+iJOLjmDV06jttK65IMdhxNUcmfMqHgTRO2dfDlslfHhYIqtl
         gsnMDWOxvyaOgYBHPaK30iALYCveBSeNUzwR9r7gKO7UuaLw4EBY5IQIXlQK8PktOrJ7
         hMG0snLaZ55E36MDpgTx89xCXw1q8qO8A1v8FiLf5PRW+OgsSeLXPIQm8GSWNcWOT+lJ
         f3qA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        fh=OYsLKoIIdGTry6bTdVSEkTZ7DBkue1iSypJW7W37NyM=;
        b=m3ltA5gwkMgKB23AdtE1ZVDX28tD+6dt2uXYaBVTUGIUJdkHWJCkx4wp7c02FEiezN
         kdfJgGEG85oVAC/4BIB1P0J8SY5wnE6Uj20pz0nTd7HfixNXpwttCET8caLiq8KqHKlR
         7eA7hMh0pxtk9hSISyIDQw11C8+XEvr5rduA24ApmCSDlfKGO0iMIX91pHGPvIy9H6QO
         zxoINaTCcN18a1mFv/BOyXRToBmNIYQXlI/MtijDPpqcP0idayYYLsltbKl8voKKVCOd
         8Lsw9+X+1MkgSa1oYxz5LrxzDaW1ZpkIo7IURS1vgCLRN7tp1cJ9rKGiOD/8DGm/DOgD
         McTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796505364; x=1797110164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=buQP7oY0MLq7uTKwr2cVoFVDMcoT1Qm1r9FLxZ4MnboG501Dn2kaC7WmqdxDmkehXF
         9LpEufytXmNn7kBr3+XKS/4uXO8EgJZMyxr0D19Ol95Vh5AT+NFPjobKWdzBLyPyKhhg
         TW0RS4kjhj1bdoJTFcpdLJNpHmX8oFTIFaHb7nEVnSBe2dUSQ1fH28vAG5Q+t5xCPCF+
         f39iCu4tjfkI399CAnkpLvyaLDZNuhwTneAI9zugbvUUPKfCNfQsAJ1KnzwLYzUQlBH7
         Sxyb6n/FqlRxHqiAg8gjVpbudC/bKuFXwY+Le5JYO6vAy1eK1vSeBcmvsLe5G+BTPsDv
         Cj5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796505364; x=1797110164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sG+KsOyYCNMZv5DV4fHQgU+9Nr67d78Ahg8DiXseVOw=;
        b=xBmqOZ4l95aCVmiUfdEjJ87PT7LSWn/xgz4K0dBMgDVYJJWcobDJW8jPRHCGbzfAfA
         buWDSggEBZG38xNF5LV/rXH8jasgRcVK82AxRc/RAzKvdWv3AnT1VlfjWnMpOHS6tAjf
         Q6GyilYUx836U2glR5EVWFoGtIUz3cXK1nvGoOIHd7m9PcwFxeW1AZHIGBocLrVhwfdJ
         EWTPQKaCKopHaPA1OdRTA9DrGpBMTt5IERqeo8XVtvNF4x1vF92Pj406k5NBfT3NOItK
         xdUiUeY3yIYlYxhaRzUMz5IyReixMpjolHvFQLatGekSg25Tw3Xvr/+XHFJmHiqGiJLC
         oBpQ==
X-Forwarded-Encrypted: i=1; AL+hErEqrkeHT+qfpPUFoE4ghU4mCTSVTzI2+WCCcxiZtgSvJb95BW+DPbnr6QkYfZqZ+nMd7GiFcWPpiws=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3ThzfubbJqFAbqYw0/S0geJDfiE4d0O/FkMUEJZFx3mvLWl2B
	bpq2SdDZS+907ZeUr5p3N4LWJvb53LzQiAjwMeV6Sok2cQ10Xh4hkzZK3wp9+XvNEkHLhSJa3sB
	5U3Xf9c3XsRvVNnyX9+ChyCJOJ085+Eg=
X-Gm-Gg: AZFdTZffOu5n1RhNsRS9B1otOaJ9pT1zjUFK0837lsu/5SjEATD3QwHuw1mh/2L5vC6
	Ac1Outept6dUeKOtl0t8xVprnbCPC559OpmTbWp7padyfddGqkzTA+0p9+LFp9j54jxe0PZ9wmw
	K8wvfpLp04GeHVScWTOIFEf4R5L2oKB1sf2GfewuHtAFyK9x6xfkqX7068Wv3Pl7y2DZZ7zNKe6
	+EmyLfXabg2CkJ+m9XR1XXHGljNlcQA5b7a++oCxa6pjIWuJMeJoXzfyhJ7B5Vq3xMfEW6o71J3
	A2MM0Fv8+PXsQByWxL5z42voJN9b6lwqnzp4CB5tWu0w0eQueOvfhY399qjBES1tWgREHJo4uT/
	9oI2jj/imHYiIgUnL3i8pv5RH8OWO+H6awkplE52rpIEuZq08zMNoluv3DbG/ukhe0fb8lW4=
X-Received: by 2002:a05:6402:1ed6:b0:6ba:649a:34c1 with SMTP id
 4fb4d7f45d1cf-6bcc2253034mr3017301a12.35.1796505363531; Sat, 05 Dec 2026
 13:16:03 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-12-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-12-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 22:15:51 +0100
X-Gm-Features: Aa3M54pTj1fjzp0TRXvJJeSzO2kvNFrt8emAAYp3mRVzU2utUakcNSM9ayY_aqA
Message-ID: <CAOQ4uxgY4jTvhyf6Mw62v1=YPh3=1BRCogyVasrv3nwQxM+OMg@mail.gmail.com>
Subject: Re: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Add support for the new fileattr API with masks in ntfs_fileattr_get()
> and ntfs_fileattr_set().
>
> To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
> helper and use it in place of the previous checks in ntfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>

Nice and clean!

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

> ---
>  fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
>  include/linux/fileattr.h | 31 +++++++++++++++++++
>  2 files changed, 67 insertions(+), 31 deletions(-)
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 68e66e7912ca..f20fa46c0d61 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct f=
ile_kattr *fa)
>                 xflags |=3D FS_XFLAG_CASEFOLD;
>
>         fileattr_fill_xflags(fa, xflags);
> +       fa->fsx_xflags_ro_mask =3D NTFS_RO_XFLAGS;
> +       fa->fsx_xflags_rw_mask =3D NTFS_RW_XFLAGS;
> +       fa->has_masks =3D true;
>         return 0;
>  }
>
> @@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap=
, struct dentry *dentry,
>  {
>         struct inode *vi =3D d_inode(dentry);
>         struct ntfs_inode *ni =3D NTFS_I(vi);
> -       u32 allowed =3D NTFS_RW_XFLAGS;
> -       u32 readonly =3D 0;
> -       u32 linuxflags =3D ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
> -       unsigned int new_fl =3D 0;
> -       bool forced_immutable;
> +       u32 linuxflags =3D ni->linuxflags;
> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
> +       unsigned int new_fl =3D 0, mask_fl =3D 0;
> +       unsigned int new_linuxflags =3D 0, mask_linuxflags =3D 0;
> +       bool forced_immutable =3D false;
>         int err;
>
>         err =3D ntfs_emergency_state(ni->vol);
>         if (err)
>                 return err;
>
> -       if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
> +       if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
>                 return -EOPNOTSUPP;
>
> -       /* chattr passes the unchanged read-only flags back to us too. */
> -       if (NInoCompressed(ni) || NInoWofCompressed(ni))
> -               readonly |=3D FS_XFLAG_COMPR;
> -       if (NInoEncrypted(ni))
> -               readonly |=3D FS_XFLAG_ENCRYPT;
> -       if (fa->flags_valid &&
> -           ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENC=
RYPT)))
> -               return -EOPNOTSUPP;
> -       allowed |=3D readonly;
> -
> -       /* Case folding is a read-only, mount-wide property. */
> -       if (!NVolCaseSensitive(ni->vol))
> -               allowed |=3D FS_XFLAG_CASEFOLD;
> -       if (fa->fsx_xflags & ~allowed)
> -               return -EOPNOTSUPP;
> -
> -       forced_immutable =3D ntfs_is_forced_immutable(vi);
> -       if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
> -               return -EPERM;
> +       if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
> +               forced_immutable =3D ntfs_is_forced_immutable(vi);
> +               if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immu=
table)
> +                       return -EPERM;
>
> +               mask_fl |=3D S_IMMUTABLE;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
>                 new_fl |=3D S_IMMUTABLE;
>                 /* Do not persist an immutable bit derived from the mount=
. */
>                 if (!forced_immutable ||
>                     (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
> -                       linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +                       new_linuxflags |=3D NTFS_LINUXFLAGS_IMMUTABLE;
> +       }
> +
> +       if (rw_user_mask & FS_XFLAG_APPEND) {
> +               mask_fl |=3D S_APPEND;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
>         if (fa->fsx_xflags & FS_XFLAG_APPEND) {
>                 new_fl |=3D S_APPEND;
> -               linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_APPEND;
>         }
> +
> +       if (rw_user_mask & FS_XFLAG_NODUMP)
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
>         if (fa->fsx_xflags & FS_XFLAG_NODUMP)
> -               linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NODUMP;
> +
> +       if (rw_user_mask & FS_XFLAG_NOATIME) {
> +               mask_fl |=3D S_NOATIME;
> +               mask_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +       }
>         if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
>                 new_fl |=3D S_NOATIME;
> -               linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
> +               new_linuxflags |=3D NTFS_LINUXFLAGS_NOATIME;
>         }
>
>         mutex_lock(&ni->mrec_lock);
> -       err =3D ntfs_ea_set_linuxflags(vi, linuxflags);
> +       new_linuxflags |=3D linuxflags & ~mask_linuxflags;
> +       err =3D ntfs_ea_set_linuxflags(vi, new_linuxflags);
>         mutex_unlock(&ni->mrec_lock);
>         if (err)
>                 return err;
>
> -       inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
> +       inode_set_flags(vi, new_fl, mask_fl);
>         inode_set_ctime_current(vi);
>         mark_inode_dirty(vi);
>         return 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index d62b1cafea84..d237465153ac 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file=
_kattr *fa,
>         return true;
>  }
>
> +/**
> + * fileattr_fsx_masks_ok - check if fileattr masks and values are valid =
and
> + * supported
> + * @fa:                pointer to the input request
> + * @allowed_rw:        bitmask of supported writable FS_XFLAG_* flags
> + * @allowed_ro:        bitmask of supported read-only FS_XFLAG_* flags
> + *
> + * Used in ->fileattr_set() by filesystems that support masks on set, in=
stead
> + * of fileattr_fsx_ok().
> + * See Documentation/filesystems/fileattr.rst for the full filesystem co=
ntract.
> + *
> + * Return: true if @fa satisfies mask invariants, only requests modifyin=
g flags
> + * in @allowed_rw and only contains supported xflags/values, false other=
wise.
> + */
> +static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
> +                                        const u32 allowed_rw,
> +                                        const u32 allowed_ro)
> +{
> +       if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
> +               return false;
> +
> +       if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
> +                        ~fa->fsx_xflags_rw_mask))
> +               return false;
> +
> +       if (fa->fsx_xflags_rw_mask & ~allowed_rw)
> +               return false;
> +
> +       return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
> +}
> +
>  /**
>   * fileattr_has_fsx - check for extended flags/attributes
>   * @fa:                fileattr pointer
> --
> 2.56.1.dirty
>
