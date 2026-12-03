Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=eE1CQWYNS87xmNV9xOXJ77/MF6EHFk0ZDaFirZfgeVv9DC6RbEvY9LfYDf6Dfw8ifhI/
	 S14wgdZ7JYoWX9VDBHsfNu9SzQ8vLuBXn9EaW9zk8HyPSts3F2bMQOBnkyBqbmda98nS2
	 Eeml+yOeiE2yiz6dJpd7blHcJ1bbL13aUzZgGR6rkxU2gJkW2orNTHf/xN065jMrlGHib
	 K877nEx4J7pFRt6Kd41iFF/28gF0bDub4mo/JccT7dchoWCypjTbOX4GygsMZDw/ftfme
	 KbfX2fhrKprQTOQAL6O3gXNiqw8yra0pyBYR9WKyM7hGiZ470dqPhlDf/t6XestOSEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=FyskDZS1pU+AqEv1lsMk/KD43mhwZsn8L/Nro6lxtRQaM9hRbw9Q0ibob86m0Bgp76Un
	 tp3n8hdNlqJAkOW4K1wh8kSvA+pCeUMHJuRGBoe0ZsYx4F0ELRUmRdu+2BkU4MmJJhqnA
	 8IEJFOYIlXliKh1SbG5bVstQPVRYSHlW91zOIUMzdryGRZ8XipXai2ZvDEEOPZo9XaIQU
	 uTerC7Nwhw3em8FqCxv9NzfdfUGRp2RCDceD3OV9tAng2EStkSVbGKAMydPHdP+lURbqe
	 C7xxkeTpRRzreHVVnYnj49eMa7AafXyFePTtCUOoxN6sWJwe9xvOwUzO7PUxLAMU0BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF8D606A33C
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF8D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c50e26763a4so2435666b.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=ZlEdBrcGWB+b/woO7Zcxjzq4j6+WRETLCa0asrduL+C2JVBxgNy7U9tZFJznnnpqH6
         cisuiKSpQGsdYHldN/vjJLrQ22OvqTb6vqg/z6mmzbv7GJwbzm4pB5XfZi9yAGJKVrcg
         Wwy9ce0gyyC2PlAfCy35YifClsZ+1SJRckjbAo0ELmdPW9khPZ6MLKMoRLFg3XE0OpSx
         eQTkvMG42CN3p5Yg0uyulmdOOmbWRHGE3G9vfPl2t0e13SRfd9q/ixhNOw8RIy3c493l
         64zLYUR1z+qMsN5F8+EemJtAA+62d7hlPX72+r8b1EE3PerVrCE4v55hgFK0PjBIzxvj
         IrOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=CPFbRmZUBG/vZMQeTpQuHJiRuDim4z1kRJ44djtWqyw=;
        b=TdtLOJKLRKHgHuNWJZ9kKwzZzpcQKiWxWZa5HMJhg/fi+TdiOOzIozC7cjVNnaTaHu
         C7x1IPYQc7lxQ15FS80vZ25XfIt7OlcAG7Ip/lpwQ/747emoihQN4RucjeI0vUiNOlM1
         ZIfHWFE80FJMoWT2fBzcveiRs342pbnKbODQ30S4Xl3D3U9xrFT7EwIkstBoWf+jFw/X
         ++Sykk3LHL6mxxjjCyhG6TZcRBEUKtFuYnePaURUrL02bK3IKWU5s/Xm08Ws4qGib9N5
         TyyZShux4wxQJxVJkPrGo6Z3xWtkeFjSNGSl6FzLbfF1iSwT+LcMjizCbyKts8LrJzAx
         QWmg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=M+Nfe4pEQ7Xb51XPsjCUcMZnmQLHwr1FrAopl7VlLr8035K3ISf18f1t2RdylVIb6Y
         JaFGMXEkz58LfiFjkXqA3Lb0t/wfj0IhHEFx7xfi2cvyOnwBdOmDQUsdpaMHEx2lu06m
         uHaR3OIvYo5Wdqb3K1FVUi4vGINuXHZGx63Z5ZSxhFpe7tvxPdE4whSXovUBrNyQ4IzA
         9c48DiQ1ltc6WicLiR1MdzUk5o1yzHshvqdyezDNWnrmZ/yQWhnHVx/vmenu86+9ntPN
         i4OLjIDtjm/tMPnYugyIYPRwSBGncJsk12DTr6DTN2A/BYFgYOCG//WNgbLWI9U2Bhz6
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=iD7A9HrpCg4/oKpF/BD8uaYgNkwFAv7such6pKGK1AQaOciXvrMXg7tqZR+SAGuPJH
         4jjKZSpYhC7DPTb3pfg8fELkTIJARelUVqtpttZkSTIuSCHGQBiNKuI2SuVj2reCLhpB
         xIfq2nIiGE/YxW5kt29KLdXYJT038DA8K4ynxMKS2oxQjwjnoQe3UJmKFfxTYBy35EHm
         cTyvtOdbGZLxNT6HSk32820N7Sk21vPgotu56h8ftlRskPJJ/Er+ZwZJoa0khasVPhXQ
         FgjRZepDlKnUp9aw4ZmQuvN3d75xPBPKhjP51pAVpGMJLfexxRAV9RrIhNN2gzMkfzPa
         nW2Q==
X-Forwarded-Encrypted: i=1; AL+hErE7fXdx/GHBW2qIFoTJyhQXYPXXj0he28pGcolg+n8H0iM7rRIcZ+TcAlbjLVDUYn5BxdL9lT/QH4g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7qhsuXwA3WNCVYNWtM1YSfRHiPdKooy5v2Tez/ceemqgjssTr
	GPrZDeso68nuTIg1zzqOi7gulI3YCigukiDQRmqxTX2TYV9GI8lq60eLsmJeD0meoyjT5+JVmr2
	n//snzab49g26SZPJ+oueIRsXXMgYoZU=
X-Gm-Gg: AZFdTZfXU3IuTi8KAQNTN1LKa2yzSeecY2D2pNl04wzc+NA189L/vEQo3lU09Qa5Nzu
	/8Uc5tlaFoW/FnxfpOpZpYgIYfr5QfflmjmqEy3bClMAqlH2q9TLWaO3V39IhjU+CaVgUB649+8
	c9/F0D+QeBjUDk7Wyc5T0YKi5fGEUxUFYJ/HKXlTSCy224XeIZTxEFMl/QBjkEbBbNPVPPstmmZ
	MmW85eWO/vAqQte8jofatGuNj/ICcm+saozinhcK2En0rLGr1gBXtRzIrc8cuuNN8z2ga6JJ/bF
	0rxChPNQr1n0wKfypYmobFnzirvA/kWBzy/VBU5mfr5+efPmRXK7A8nIjetLvUM94C+SMY+3FG2
	Eh33K2m2T5xjZwsryYH47Gs/hjTRlbOV50vewBKGjE7puZGq1zZMZ5Ul77hDWLzsWtNjCHg==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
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

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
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
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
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
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
