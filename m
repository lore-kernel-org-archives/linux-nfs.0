Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559570;
	b=xBlRUAXMsc06w9bIf3/jpaPSFU7WUSNsy1eL5e3VvlpQVxgh7OQaj5oKkRMHTXn4hNEa
	 qKv5HmE2VvGf77jYqda1EdixNjEFrGoPHsELfdGLZXZyVyZ2Lr08Q6gGBPode6D5F7t6w
	 fFBiOPgECjibf4JAQUAS9BGAzCL79i/hrN1shUUN1xHa7OODZKiemFRHcGekxlj52qEC7
	 HP+lWwjaT+IV2Yp6MUb5BTaMKYqZUs7YvGKqSuzOoJl/53MGQIMf8eZCREvMfJugJbLGm
	 MVKzBKYPuEo/rvmYKQgXpIAjVI/2PB8FpDBqCQgiBsPYK/nXwpJNiCb+tuLraDkOPYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=bNpRX0UK94IjIlR5DgW5NsAdVrJRPjdy+/1WCtKS0lDq4QFSjHzX8KP/ZiHC6SHvGLR2
	 GtaFdOpe+87J2EPznwFEpyDH2sSQrKEUdI6bgS7cnTE/UXUUmOodaYhhlZWwLr5XW8pVq
	 1vgrTWFOWPdpgI3sJiHb/e90ypbKMtpkifwHtmOdUhbPdX7n0vcGdKvVzthX3uhFMgtn1
	 vUWV9FLQvOJd7imi1co8eYh/vFYJIpSXDrR17WoFpKMZZiaQBO2qwzzy6u6tvQQWExkrr
	 YS+3Z/C4X7Uo/BuwqDvk7QXHaxs3UefHu+stnjAIMM87iyW6Gjgz8msZLbX8jCZNPjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE0D606A326
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE0D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso3440179a12.0
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=ea6AG+sO2zG4NZkVlVnpin+9Yz/41WJa30lxM2CqUqMLfNJ/+3tJ4WiGiz4qiN1E3u
         Hm9vtTUOtWeCRuB7hkUrjh9k/kV5VPD1MeJ13rVlVzRDvn02agh1lNYhlIKzxCl4Mldr
         4iWB8Sfy0MLK3f6lmkOL4nPwvPATjy5LssqDuCg1DitQErOR1A3SYJfTKiHrBlfrAfdP
         O/iTpmlDL6TLSIUQkn8tbP6sMw5Yrh77v0V11JwNzKAXEGr4PLcw63Q0s4xSGfg1awr4
         M3n7wYjKHJKp5fA/889rB62yVRHOKmywEXJ6hTuROkvTmatgL8TYRPm7bEbyEA+rWaxz
         7GPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=lSqiqLvdeITFeYyFVy46AsDC6zErSAhP46Ag3JhjtW0=;
        b=qSxJEikh74uQtxyxZiNi9VYZL4I96/rlNBEVDeP6HGt5FLEEzs+i8HiMkgOAmFkpXP
         JonfRFy/zYtuSMxRStTeFUMfcLVHGJz5+2u/okeNtqbkouBlaxLJsJ++vp1dL2osrUpv
         SfF2KsQJWvm63LBeqXEXFMFt/0WzmJXtFd5G2MS73kKZvWsB4X1Jydi63lwtjGU9KmkL
         VmMhSDu4MSTpxuUQwvhP4625ajvXlXZIPsjkb34tr2r4fA6U/aeKSBXozDWtV25NQZfR
         S7+kcNt+VTd7OH7OiUjXbJAgYr1a63rLU4U/uTtIbtUrDcVSurhRTmQ0RusxSgzLMHP1
         xXjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=a1Z90AhR31O5W3uMt3cAo5ilTu/l9tBFsKgQpcaAq1YMtRWcNEd145oBsp+dcACfvB
         40EWsosc8Vtb3OH8HyUULZUlyoqrTNdkFVOS8gG4y3H16yj9u3t5sU1NpVLcQRvfz8ZN
         gsNk/7cCJBZykIuQN3JC8jeowjE6zKLX6niEDt+3MdlMC5D9Re0PTZlO+MBaT+4Z2y4O
         sVq2iYPkvLw5fX3Jlps1pRBkyvGrqiy6xPKRoW/EApKfKFbnuNht7F9ipuu7BRub2RBl
         d5RDpLeBcNfmv3OfV8N4KEWrfgHMcy3Q+UqNDkZwM3o5MouclAETkdcEFKdc7WWkLJiF
         ACpg==
X-Forwarded-Encrypted: i=1; AL+hErE+X1XlfgHniGPS9tbu9pT6fFR6L2qg9dRaMBxFBADQ/OFsA3/p426qkr5J+82Bu2dwGK+yEYzESrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiqFSpOCI8YN4cMrG9GP2TOfQBR9ErUHy1O4CMze56KsNZLsKe
	2lryVEnfLMKLYcrVYaNz9/Fr8Advwse3BOFa0OA5B3iexpLK1ZrLTjt+egDDIx/zNHOsQye+RoG
	Ynd3uUx+U4duDQUrPjtCrujjoHtvs050=
X-Gm-Gg: AZFdTZfAmTiZVkS+QkhE2Sm3+EbLetQ07OnvczbX1wuGGiRy4CaQcv/nGQ7aXpUIEH2
	H3v9FBRB3J0RufX2gwAxIL1IyzwfZ2XiWBSiOTpFOOPtnFqAUrnIV2TEdlsPrTMjRMvYyXUlx53
	TrOFdZElY8Rdd0+um2f3eUijw0p0SSeh6sJ1WEwF4uy8qeB+UMXpfXiq1gqidRxwV6Yjg0iX7pr
	VLpLqFX0hgH5FnhXmBKh/IBG6EkApuCRsC5rPDa5jb1rIY5ALgjH8oZ+l/CvdhNxLoCCNsPLXSZ
	1EDsvcpnZPrraVbm4l9MKuYUOoIS2kTvxII+vaa+UWJH8RoM//5vLxUyVHKFcs4EkaMe2aWpUE3
	p3uLZ0nkYDikKx6CH1WQV1aJNV4vrQxwr7CjhxuVNzE0dWL9923J7oKyjdLt+8TzGumHXEqo=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
