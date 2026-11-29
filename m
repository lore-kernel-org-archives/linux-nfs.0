Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795944741;
	b=Y9UkKkJt6aclI3Qe2juPEJFooQZwiZFJI3VxAFWS2cVK3hvrdKp/hq9+POA7JO9CowsS
	 WTSYfqZ1OtN+uFwWrnKqlhQPRuGvug3iq0xlGt6sI8DPCfx+tM25WyLYAG8eporcZRwUT
	 GP7hDk3iglaQgdVujGRRuvei04fuJFRRV3cc9yBRmIMn4BvqgOa+iHvyKS5hHR/uvNeX8
	 Z7ApEDmADsKm5BbAcUhGQ1MR/u5xV0ALde72+ERx9XjCLJc86mTi1LimFS+7qoUWKySyn
	 cerr/laqc6aNrRcMXSqX2sYz1KrXmSc2J5unro+4JBr08d3zh9Io+KenXUIMWTJYsQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
	b=1p565a18H/aAZWncSpsJxDWppLjJYlvbfF9OyooW+qlv74VNnseG4sEaBSN65nLO530o
	 IGwO0o1vP5jadbMAt5OdKBUWOu0RUdR4Aj63XDvtiOeCSnSu+LtAI83Od1MNRcFYnn0GI
	 YtBM2JNZdlE236/UJENokd/gCqOPuJbE2fqOB9PPQqE/QHe3EtLBpcCW8TcwUL0UqxgJH
	 s6j4UebTR1PKR2b1D/f1Tg6JeCqsodbRYsNtP+U0grxxMTY8OHNWsQm18XA1KoQts8/Zp
	 uUYeACEfyAZKszyuBUD1iz1vrNhlQQIh3qEYEkqd27jKoF2oPMIWugpr2pIlc342F3g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330D4606A325
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 330D4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0yAfXi16
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso12491237a12.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 01:32:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795944739; cv=none;
        d=google.com; s=arc-20260327;
        b=HDssSau20BrZU/i83JuLy+r7Ky/pX6aVJVqyRqq4DhQo0KbU6RVR4ATppx/uXBuDfq
         OQK/Iw3apoOojXObyoiNO57N1xsBgfEgctRETd/4Z5ga1xc7jO3c7UD0g8zwfpw/q6N5
         LoRd+VV887kQIJRpUqbcIm3aMqss5C4xPM39Oy45pJUVzdKTh9eDP7AyEtHJO12xaBW/
         Se9rW2qdfy8L2JYFuJBvdacyVK30S80H5bfm2Cdyq2pJBI63UPqBnN6rJgYM8dFB776B
         36Qp3uOSa/K/cmhcuG21B4Mq9ovqqMllUYjEfjDVNSRTSOCc/CUrEPlua2HHgw8/YqbF
         AQ2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        fh=QL64guc+u1QQAkHnCtYryKiyr8mTyGPg5jix8a9hZ9Q=;
        b=bRbrInDYvhE2YDxunpkm1y5Cey+phAIZKBZF0w0LLb6pAcBqHAwMalVH8AG2xPeLKZ
         aXopjPe1YWBagenyPsHDp749TvCpJaTenbAouefZkk20mSrhv6h6qKNwP2wt5cldQLHS
         8H9kkuXBPJtyy6AM7EYBoqM84y8GIxQ6TAnx7Ts+jZMgxZlPAJkAi0M4EnJI/5sx/NWx
         Z4sF5kYF0dWB68Es8kwMcV7jrS38T2MZxtQFiKs68CFrbZeKBNERViq+pGZH0cr7fwMK
         UVX9ElesGAQhkmg7W/ETPnSCLNMznPM8ic2PFVduLCY1RLfyH0jwFEe7yFxsmuCk3Bry
         5g1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795944739; x=1796549539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=0yAfXi16T0ip+wm5cU+rlwO3cHNLBwQR66WcFvCCNQbtePnArYC/ryROh/Mtd/a35o
         5cAy8hhQowvwgmETs85FnSGdtOGk6YJjl3DLBUa6yzBpwKUGG/Zp9oWZ3Y7Ln7SZI0Ni
         goIA+HhxrkbRW7sceC3/zirPbq0l21xQPnk8mGxkMC/NRfq7mINBdMVi29Ss9wjO5pHp
         tlXg1PlRyeuzMj6V/apEvsDrGDIhnPovhfnB10mXRcMfDP81bUIbB5qMU99QyU1KgSHQ
         Q64pirAkhhgJlydpWoT+u7wTgU6ceaKqTcCt1LdlwOp71+vPwSSo2IpDc+4cecATsJAa
         PtbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944739; x=1796549539;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JcdJNFembJ5RQykv8+h1lvwK16EEtElbEo7/FtONi0s=;
        b=DvhpaGgCBXhsYu+4MfLw3ocZfKAEmYvqErfCF9LoD4WE4Qt81OdNfbn+jzpNNVNlAi
         +hNUq2c+hHnj9w+T2y7qKUlClkXke+KrX2GPoJsf0reyoOXrAGpk/keWof78h7YiLHjB
         ogK9RsEx5EPNkAM+axz1KFEZyW6Z9ww+PMhPmNeBtjK/47rPFJep6Ha0eBVdKj9cACq6
         /Xbs227B0itl6SuZi8zhgmGJ5x2Q0Q1KRz9/GZ97HwW8JiHzLSCHX0zxetl5ubve1SBo
         bbUSIMDYs6tBwS3hnIm6PWa7eBEn2Cbv6Spjazpc2a6e+nPLtxHeXkPud+fEPNMLxtL+
         YdDQ==
X-Forwarded-Encrypted: i=1; AL+hErHlX4HJdn95VD/l/2HyjGkK0bcsFdJuwM3vIiciwZ6FhBhFihhHHlmMSAMBMyj7L8JBKRcueFTLrUs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q9r/fyADMr1+gAojoM5zNGhKWQKFWNg+V7+HmSpLuRiuuIuet
	NlEb2NMKgoSKjkoX1VYCfoO2jBcVsLjIh2syT2DTTanPBh55g2AA/Beq2FSdRXagVwxDMp4iihR
	Q37x6B8TT1iUZMOggMHz7lqLAGDuDcho=
X-Gm-Gg: AZFdTZd4VKJXC+FfTQtAEAY+9o+KoKhGB1di/xLW9kX45GZzLDw916BGGtphZKhVnUR
	T73yYf4asVgqE7TKg7flWx/WRT3I3eU+hWwsIeKLgDT+tSLLO+12GwveSii7JUv1y39eH0AImM/
	XmgKdc/cBv5v7IEJFWNVfbzVtJIvPLR1Ny7pkoHpwR9YEuQXXEs3OrbWA1dJ2JO97Mfor19ofsp
	ZUbGpk6dQ7+VkMalknFL0G/jyFCIRREcPHF3NkhxMaQdKK0fy2j0riJYwyRpPEQc2lV+j1+MJwH
	xuLcGuQ09YwjQYM5YxmEvyHIXJwz39/M3k5KqlqvNpQyovQiBpbTTEreChmf4yljZRTpldKdtPS
	OkPCkLAWd8LS+4H4WDMXg7f5YQp0DslHfUlOc4pAaYAiIxdcJdqxqhtPgMjJfhOsBOttLkQ==
X-Received: by 2002:a05:6402:274d:b0:6ba:92c3:fef7 with SMTP id
 4fb4d7f45d1cf-6ba92c4088cmr18422681a12.19.1795944739176; Sun, 29 Nov 2026
 01:32:19 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024233.2361718-1-koray.fra@gmail.com> <20261129024233.2361718-2-koray.fra@gmail.com>
In-Reply-To: <20261129024233.2361718-2-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 10:32:07 +0100
X-Gm-Features: Aa3M54qP_LFyaLbWuE0O3zIQY2ZkbusFexbBIXydIUzSLaQcutdYWVb6KlphxuM
Message-ID: <CAOQ4uxip52JtwALanExgK6Z0H=LTgKq-6fhw7w5c1DuY4NvRfg@mail.gmail.com>
Subject: Re: [PATCH v3 1/5] vfs: use goto out on error in vfs_fileattr_set()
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

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Switch from using if (!err) { ... } to the cleaner if (err) goto out;
> in the main body of vfs_fileattr_set().
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

A note about RVB/S-o-b order.
This is not a rule and not universally followed practice, but for me
S-o-b is signing the entire contact of the commit body and commit
message above the S-o-b which includes the RVB collected by you.

If this was a standalone patch and Christian would be picking it up
to vfs tree based on our RVB, the history records will show
S-o-b: koraynilay
RVB: aalbersh
RVB: amir73il
S-o-b: brauner

But if you posted v4 first and Christian would pick the series later
history records would show

RVB: aalbersh
RVB: amir73il
S-o-b: koraynilay
S-o-b: brauner

I think this is a more accurate representation of the change record.

This is definitely not critical at all, but since you are developing your
developer SKILLs, I thought this was worth mentioning.

And also if it was not clear:
- You never need to post another revision of a patch set if all that
  changed in RVBs. This is something that the maintainers pick up when
  applying the patch set
- Please take care to carry RVBs yourself in following revisions, as
  a sign for reviewers that nothing has changed since their last review
- Please do NOT remove RVB for minor changes!
  This rule requires judgement and common sense and the definition of
  "minor changes" may very well depend on the reviewer, so if unsure
  you can ask, or better yet remove RVB and write in notes after ---
  what changed since vX, so the re-review becomes less of a burden

Thanks,
Amir.

> ---
>  fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
>  1 file changed, 23 insertions(+), 22 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 833e03810b24..40d6518f1d8e 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>
>         inode_lock(inode);
>         err =3D vfs_fileattr_get(dentry, &old_ma);
> -       if (!err) {
> -               /* initialize missing bits from old_ma */
> -               if (fa->flags_valid) {
> -                       fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG=
_COMMON;
> -                       fa->fsx_extsize =3D old_ma.fsx_extsize;
> -                       fa->fsx_nextents =3D old_ma.fsx_nextents;
> -                       fa->fsx_projid =3D old_ma.fsx_projid;
> -                       fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -               } else {
> -                       fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -               }
> -
> -               err =3D fileattr_set_prepare(inode, &old_ma, fa);
> -               if (err)
> -                       goto out;
> -               err =3D security_inode_file_setattr(dentry, fa);
> -               if (err)
> -                       goto out;
> -               err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> -               if (err)
> -                       goto out;
> -               fsnotify_xattr(dentry);
> +       if (err)
> +               goto out;
> +
> +       /* initialize missing bits from old_ma */
> +       if (fa->flags_valid) {
> +               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
> +               fa->fsx_extsize =3D old_ma.fsx_extsize;
> +               fa->fsx_nextents =3D old_ma.fsx_nextents;
> +               fa->fsx_projid =3D old_ma.fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> +       } else {
> +               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>         }
>
> +       err =3D fileattr_set_prepare(inode, &old_ma, fa);
> +       if (err)
> +               goto out;
> +       err =3D security_inode_file_setattr(dentry, fa);
> +       if (err)
> +               goto out;
> +       err =3D inode->i_op->fileattr_set(idmap, dentry, fa);
> +       if (err)
> +               goto out;
> +       fsnotify_xattr(dentry);
> +
>  out:
>         inode_unlock(inode);
>         return err;
> --
> 2.56.0
>
