Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089982;
	b=m3IU9S0nt9y1wwpoKkhKvu6iaUlDHC0KXIJfQG8MS3qojy6kSdlmi64WBpEHOEtsvrrX
	 SNiqDU5HKIC6pcIHutuQ651wyTU6wdUt1UEKRTFYS35f1+R6glv3GxCwfMJe7V3OTT+L6
	 GJj8ia83fl6oFmnkD2DjoTuZ5QMSxLD266ywXxZyEB+Bhw4u9GqhWY1DXDbCiOaBhAsyH
	 Q1z4VfrYwo2fzQPlj8RAqxbao/Qpb7ferxAXxNNwPX6+Gwqo7SK+5I87gvwoHtDzVMCZv
	 yFMN5xkA48VySnrCa9Zr4PqrC1ySjX9Vx1k1V2pm5eN1vsFU54z+1/xdKlcDajN79vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
	b=EUbO9c7jFnplGSKDlvCcV4whxm+URjA9hH5P8iF7upfHuSjGtJiS89zEc/gukdlTnY4X
	 0hFPqQxMhTJAJbFadxEo/x4KD0S71+J6wM6SSh8inTPc0F5V59ETBPpsBLG6qXJ8beyQV
	 +kyOHzXmOncqYMN0kpfxoI8z6jjHuVdhOxq0i8U+AaFOmBlQYku2oerw5nI1i5JiInssH
	 F6HTuICoKTpfzYVpGiiO4C4cFPMQyMdAM76VaH7FrvDaU7jH+ildsBv4P0/jseuNGyVkp
	 BZYgIgEp8RixDIBZ0k6Icoa8ctZr9LlJ8hxkM8lNV8gcdqYpfWcVUdu1G0wgaimC6pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2B1606A334
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2B1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=osxtUmCa
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2130225a12.3
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 07:39:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089980; cv=none;
        d=google.com; s=arc-20260327;
        b=C2WgaYDP0ec+Sl/DjAPMzf6TYAMW8+rdia6uMa+4+4wTy8tpsHtfclb2qySSd1Ebkk
         YISzDNevKVcsRBiTiDldqUYNldF9v4Tk55EZ+wCOZSvCHCmZfHdlge2d1gjoOivPJx0u
         mCMBpkHTewEbNgY6uaUqfJ2LMArq+Jia/GePEbSKv3VWXUMjghb0uw/jT/yS4LOWRXiI
         CXyDXzrOMBxzLYCZW8DPuNF/G0wu1wfSN1zwdJtziwLRcHOpTa3s31qwScnZv7j+DqzY
         B6OnBPku6mso8g0kod5FXokw26dvMDf5eYIxb9ZpPOZIXvyvMzCoI4avY8izEUW2eM8v
         rttQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        fh=dITpkF7bgGOKNMEBEs2RfMRsEM/63BlQV2uFMwf7EVI=;
        b=mDiV9xk/NCaRGFAFyB8ACkvmEW+8m3KWSr9/FpA97fOu1L3DXXk04/NMlD3cH9q7h9
         1VP0AM/nDP9AZB+5gDCMVt4tWZ7PSjUu0oLcng0r0InPXTe/WQJzCwbFTmEzyh70QT+H
         Fk6xYzGbq4e3gNdxR81DLASzcZDZ7liMuLv8f1P6SVUr5VVOr6uc3DJGFlJ4Fzp5/ter
         fgmeYVkwoxemGKYMsN81ADb1BrLdEQG+QADImuyGdff05mf4/25Oj0bakvgVftqgFGYu
         J4IyfSAgZvtNdsUpHHxfpmuZCPypohrN3flObBBTXLE3s0mOMgKSvNju+7RY0cp0GJkF
         meZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089980; x=1797694780; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=osxtUmCacBF7j5C1iX395DDrsb1tAMDlfBf1o6Q9AYTzTURfVo34j7CJHtvReAZvTI
         jDuTAEqbMt7cvD00R/Jx2gewGrHi6ZRJj2aU/wkuZApjasfBJWzLR4mC5kXfeNYNCX9P
         4pxkduzOqn4vIeV4UaRuxti3pXibp0c6serTaxGtrRc4hdOszaPgXYgxLLCQIKRclAiW
         aJvrByI/y3sX8LPhje4/mikOM1cl5DNmq7IxI+RCOfEDs96VApSjrs9a+IAbaAMU0QGU
         g9Nh7w/fPrxZsXOC0p/+R+nULYq2yhgmWvqRZCG6T6zL4fB+MgxGUG4MZrFCBH5rSv2u
         4fFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089980; x=1797694780;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YeDAUPnKMpZsoOIkj9HAhIKQRBh0NuGvGCyFgnf8y5k=;
        b=vIY+t+hZaTRRIp1cYw6hhaSeRVtasw5E0SVCckuWWtYkx+Jd+jVB0sC1nv0E+oBpGp
         +lfekv8AnOgHSXywcJWQuLCd2MKJhJHKDMEKIJqf/UfaOxQf76YayVd8Sjw1whRr7lqm
         dGcZbPDkqTSCikk9Kz2KUk4J2H+pmonqJBrbqxOeWTJQg0AI+g31d6ThyDQo3eYnKCoc
         xhPT2GhMNQp754h+VTEhyKyeN4CA7H0DB1f26OWC/+39JKnAPrlP5+ikE0YOFVLKTTNV
         XPn2rytC/VrbETuWE/CPfBdpMz2RM18vhdOBOw4cOBa5oBSWYi/mKPgGSUfIW7vI6cok
         jgkA==
X-Forwarded-Encrypted: i=1; AL+hErHFcnEMDQvjPB2eAwtOFtH0OUlYT71iSUnIUbbs4ntke8WHBfTfmayWml3HSvqBe3GamlUqe1S44DI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTfpauYkFmf+LNX60BURwbMiM9eAUopWfkxUv0+xxcIWJEvOMc
	pljVfUA8Y1FB7Xd3vOAZlndBxxyM8pyPJVOOMsEGr7YfBhzUiQQGYcB1Fr3prLAUmN8FV8pUD3r
	hnj5SktZZgtQVstrQoxcJxfUl2B90Gcc=
X-Gm-Gg: AZFdTZfFwBv22YcT++7FjQjYkxfPoCB8n+IwO2QByzgbGBdgnG66+RxCLjO5itbqqFt
	d3lbNePvVTEPgAVcyncPDyKIT8zYDkq7YaaSUA6RpVDyTw246ATvbqj7iofeQFP5yHA1zpIcAkO
	gsGJwfAFrR905wI+Fz/Ea8kAu9sm5Z3wZIgc6Yx4Ed/DdnoDejePFlV1HWNXWKXEi6hDQIDfnSC
	24o6Zkzpt01zAGKs8srTu1Yt/P0jBipLD1ITPVsxeWjWDSvnmVZ/ezLgOeU2kxdFkrj+psyhUSu
	aPDqBFR+wzc2olG5kui9AH+eVVBcrYlRQp1TRPFgVFb+LxTGnH21JP9n6vFs3GUckdQF+wBoyLL
	oD27OsCzf4B/JDeop8YJr9If+8mF1/F3xvbL9Z/C4F4eG+7c5k/8Gi9BuyH4e/FgmYcNmaw==
X-Received: by 2002:a05:6402:2403:b0:6c2:ff6c:9377 with SMTP id
 4fb4d7f45d1cf-6c36c194ffcmr868248a12.17.1797089979914; Sat, 12 Dec 2026
 07:39:39 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <20261209143951.211723-10-koray.fra@gmail.com>
In-Reply-To: <20261209143951.211723-10-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 16:39:28 +0100
X-Gm-Features: Aa3M54qjrbY4kMtXsgksW5Ri0swhuUFuHNuO9fE_0_OODls1EsENC--EpKCVesM
Message-ID: <CAOQ4uxg6H4b9AHLbQ9vRGOxS=E5hR9ciFrp1f7KJRYP4dQ82Ag@mail.gmail.com>
Subject: Re: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:40=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
> the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
> FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
> encrypted files and rejects the operation. Fix this by checking for
> fa->flags_valid. (This doesn't happen with COMPR because it's preserved
> by not being in COMMON).
>
> Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
> v7 changes:
> - add FS_XFLAG_COMPR to cifs_fileattr_get();
> - correct commit message for fa->flags ntfs fix.
> - (drop RVB because of these changes)
>
> v6 changes:
> - remove ",ntfs" from title.
>
>  fs/file_attr.c           | 8 ++++++++
>  fs/ntfs/file.c           | 3 ++-
>  fs/smb/client/cifsfs.c   | 4 +++-
>  include/linux/fileattr.h | 9 +++++----
>  include/uapi/linux/fs.h  | 2 ++
>  5 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index a56363299b57..42abed47e1ec 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
> index 50be49f4c913..7882e256133e 100644
> --- a/fs/ntfs/file.c
> +++ b/fs/ntfs/file.c
> @@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 readonly |=3D FS_COMPR_FL;
>         if (NInoEncrypted(ni))
>                 readonly |=3D FS_ENCRYPT_FL;
> -       if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
> +       if (fa->flags_valid &&
> +           ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
>                 return -EOPNOTSUPP;
>         allowed |=3D readonly;
>

I included this patch in my prep series [1].
After some simplifications of the api, it becomes very simple and boring
as it should be, without any of these hacks.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
