Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796508925;
	b=Y1uND28u226iqAM+778uLnWh4AANDjz1MPcB/g1+O5NIVILBn8LKytXtkNg/n3fKOOix
	 oxXoFWoRBDG12XlbrVuYQOBeUwWuSdGixZhbC0onJ9kW4JnHcr0xIRZb7Zw3GPEA7L22q
	 qm/Xp7rmR3D+4RLxVqc6guT2IjJq6ffzeXhK+QPKNJ9qS6/9zMi2gTP5KCytqwcKFwTRF
	 uqOJ9dmPCdjzvCNjTwqSGi4qgdi8GqLHrIn9R1no43D2mFzMB3ct+CRVYzaHTMHcbyHuI
	 uFmrXVEbq3YgEWxeIUpRX3pjsWs5Y/UOVCsfmn+iGYmm+n4XkZ/tFI6NgiGitMQXsmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
	b=HV4a7K7aGOLrNgSZhXUnomGTN0ztWZzdjYxInw6QleFXPhut3JO8bNkF3/bF1AByU//D
	 Mo7guG1sSYtbcVX/MnK/GExYhZCr9pS4RJ7jBS27KaMVDabtjMYQOANSVBUCo4buuzkOx
	 ge5h1QmySRC8KWkPog1mnzKbW8E69aGAVPcWK06nRXqh87P/2rFFSNfx5vvVZBzL5iGk5
	 6gTaXWGmleJ0SYJ6d/VR0bxoYKZajC90XIJC8lREun6uELcEp0NQCpwvLGTIJHYYS/JN1
	 U9IPk0lC4/Sjq8egEH4Fu97nmbEsdO6EJDhmpUet5s7WJKmm9+zj3X39+r0EIcE2WNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A89606A333
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 22:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A89606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nXivDgd3
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3049906a12.0
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 14:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796508923; cv=none;
        d=google.com; s=arc-20260327;
        b=MqbMKR8CeZjjJeTt5rywCH+YGtIZoyfm3kkJerT+K5tsqIy0TPaPdfNKtr6/Yfv03b
         atXa25tGidhHplSF6pFrB3Sa7BrV3kD3KgK7Ujclwd2w48/Dwxx70g7gAWkKGBUmyIZP
         k/L/D+onhLCjzFUFZ1MiIUmeCHIQ508xtdUmrl7/qaksWAYIL8b8UU+Vyr2NDmlRt8/B
         2DjcgLi41MlSsz8gyRXlgCI6nEJpnsc2McP3alw8CcsR7Lz/VMy0PsieoUMlqC93rTl4
         SlePBnkVbYqCkWa/GEG+suhoRQEORGAdR+blwtYypY70aGxS5aRuXptj+oGw9U18iGjP
         V5jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        fh=nTd2yqjeugWUez1vCazh/Q/yw/UK1iPl2QwJFwtm2a0=;
        b=Ww9MT3f4zL+nixf0ED0fKyoCQXzmP82Guaw7qmGr+VhumDevxwUkRuVWP9b55eAdwU
         UsBBInPxXu23kqyULMGxEOTEGqb9bpsStOtJwTOkSKKkA/9eUn/zxroDorc65S7ygK0f
         X4WFdJB/V8wjzv0qKJhCVo8r+c8XSUbdZB7vzvYoRBU0n9swlpqMq1heRDRjktbi/r+b
         /69tMNYHTIzEk+QzXxyQ6k7ffFtgykHXO3ebUsCpGhjF/xAR48UUtGTQ9JCozLXBKLEX
         1+h7L3Qn4pZItsl/juqToOqRFYYoZmr/kmZvG7BAw4BjqXMYq/1augMJHajNSpi1A4Wm
         jFEA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508923; x=1797113723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=nXivDgd3Vm7cyhMY0g/kwqEhYT4D0zdsM8UgK+9l/pBrhV0YVWOVJJBiFDhPAh+2MI
         L/KCoihm/WEjYkWT4w0IjCriLZMgytTUImIO1xDngE89BFa+RU8Ei5oWqQ/3K+y7eAbo
         6Gvi3N1/SjViJ7l/hmLo41OzJzpQfmj3/kelQqnHMSf1lVbtZYq+zXGXLBWIMfTtMBvY
         Qutx+nUI95Y4aVkrUwGUef90rOKoi+1PRYEtJoVygdtJI7Z8ZABrYQggQHkYjPCo+42o
         8qxNVS6j97a+4j1oYTTdwGODot2e2pjtyeAqxnwTwigqY4VI4PBQ7m1hLeGA7dPhzGic
         KdGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508923; x=1797113723;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58+RPrbz0WbidIPhVoqY0ImXNnyW+CLoEx6TxifBC8M=;
        b=1teYQxOWyeLkB3gy3o6C8fhzBSgVnZDLN2Ebb9H2w6kay6EiGao9U6JsNvX2grprt0
         xmszikapLc/x0++4OzyJa9agxWC3uJAwAcsmdIUbj8gFbO4mDQPMAlNJfzjWkZs+Ixa4
         EyQwpxs1bbkjrI0nRVdD16c9sbGBmlg9loglMUJdQKw7yWXl72NrXdHQ98PXGzMwpODR
         aUPtn5RtGWQ0i7zb3XNKD+nwbjOGszRsqZWQj8OUP9oRrD5/P6xcGwy1FMpOHVxYVGW9
         ivrbtZYBUhgGd5pAkRFi8EI5QdT9nvJkjlORj7YbGhzti9H8FRdzvDVzdn/cIzApvf8J
         C41A==
X-Forwarded-Encrypted: i=1; AL+hErFbl96bA82YJTeoutlHohOnAXm6dJ71Ifw0byBMZobzV4B3VUo4x1eYAMZjkSIStyMHk4cCPXbi1KM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6NZii1lj0YFMoWykRZyNhIrj6lwNr9JZ3ua7P968cLEkW2VL0
	2F9ClH9rzQ9tyfuPEZzaW082cO6ITm6/zBsqXYPB9t+YQ1DJlZDd/WN187yQy4w9J8ooqzzaVJS
	cJJ8dQ9GmLM/JhwJcKNIVzOyKMAHG/y4=
X-Gm-Gg: AZFdTZcpNSDQ2to0J4MjhUfgJ/JfUqjsNDD8S5ae2tFeABUUpE5gkiiKkfIWhZxtzLQ
	LrcDlicxeUkkHYDkpnpAff6RLCsFanvgwqHIqTkW0wgD6FNg4no9UZjV/3REx5WRdE6uJE5AenC
	alEnKoEvGdZKtQPB7oFwSqL8xjBZ0eN+Q+zQiQrNVgjoCCndjbBn4tkJaZcXXXAj4C5Wow49w4q
	Ah0/I7t6kcttQz6JsBGUxVZXs9B2oQmE+RV3hv8jl9MksqiURLohtyVoKD8vQ3jy/Tq/TqZBiKH
	CARsoahkzc53MToIExwrrxra1OZbmkaNJQfR6g1B/m/biD36ulID4dH05neHP5L8TbvStst1PSc
	M9HbZUn/POBmXX4piGXEidKU+2KySHq2yZWzrLWlpf893rfA2aheNzFdNWmjJDP0AFr1N8A==
X-Received: by 2002:a05:6402:1952:b0:6bc:786e:7cfb with SMTP id
 4fb4d7f45d1cf-6bcc125e79dmr3573997a12.33.1796508923162; Sat, 05 Dec 2026
 14:15:23 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-4-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-4-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 23:15:12 +0100
X-Gm-Features: Aa3M54polua73kDQsENCUFsmLgu8k9-cM1zwNi3a8stLrEqnvxJKQ1_-UgkUgwI
Message-ID: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> Move FILE_ATTR_SIZE_* constants from the user-facing
> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>
> Move old flags preservation from vfs_fileattr_set() to a dedicated
> helper in preparation for the addition of masks to the fileattr API.

This is a combination of two very random unrelated things so no.

Please move the move of flags to the definition of VER1 unless
you have a good reason otherwise.


>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           | 26 +++++++++++++++++---------
>  include/linux/fileattr.h |  4 ++++
>  include/uapi/linux/fs.h  |  3 ---
>  3 files changed, 21 insertions(+), 12 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index cc1621d3b710..77e2f1bc22ad 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr =
*fa,
>         return 0;
>  }
>
> +static void fileattr_set_preserve(struct file_kattr *fa,
> +                                 const struct file_kattr *old_ma)
> +{
> +       if (fa->flags_valid) {
> +               /* FS_IOC_SETFLAGS */
> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
> +               fa->fsx_projid =3D old_ma->fsx_projid;
> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
> +       } else {
> +               /* FS_IOC_FSSETXATTR or file_setattr */
> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
> +       }
> +}
> +


Excellent way to make the code more readable and break into
understandable pieces but this non trivial helpers needs a comment to
explain what it does, similar to the not trivial comment that you added
above FSX_COMMON.

Thanks,
Amir.

>  /*
>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values an=
d reject
>   * any invalid configurations.
> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, =
struct dentry *dentry,
>                 goto out;
>
>         /* initialize missing bits from old_ma */
> -       if (fa->flags_valid) {
> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
> -               fa->fsx_projid =3D old_ma.fsx_projid;
> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
> -       } else {
> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
> -       }
> +       fileattr_set_preserve(fa, &old_ma);
>
>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>         if (err)
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 79371aa93a61..d9e89e171f3e 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -3,6 +3,10 @@
>  #ifndef _LINUX_FILEATTR_H
>  #define _LINUX_FILEATTR_H
>
> +/* Version UAPI's struct file_attr based on size */
> +#define FILE_ATTR_SIZE_VER0 24
> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> +
>  /*
>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
>   * flavor. They must NOT include flags that are read-write via one API f=
lavor
> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
> index a13c7b32a1bd..f77e2b929f6d 100644
> --- a/include/uapi/linux/fs.h
> +++ b/include/uapi/linux/fs.h
> @@ -240,9 +240,6 @@ struct file_attr {
>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>  };
>
> -#define FILE_ATTR_SIZE_VER0 24
> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
> -
>  /*
>   * Flags for the fsx_xflags field
>   */
> --
> 2.56.1.dirty
>
