Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038134;
	b=T9poNpDeV7sU5tf/h5/JPMxLTly1TI6cbLxKbQuZ22Pd7UCzpRdyOOHvmkrLM2PoPnIW
	 3wa8GVbnU/cjxUq5LRbJUbAmtA7fp4ydmdzAtyf3zEGuTvDUZvnTP14AaIB1dHEHzhDRx
	 Nmh5/pyttQwzJSB4fRp0Ao6v5GT5FfbDz74mxz92F9JtGHX/9cbpyU8TxzIzffYJZEHNs
	 z+MzbwIp1b/y7+FsSXdJNWNGZNuHX81XWNL9igaymPC4T7vhGSNmz4eNe3gv5BjtSiJKI
	 SdiBCH3H2nGTw8ujP78PC2et7YO0XTdtPeyY1bDwZ2l9ZhbcsMgdXXXJwCVBPxwzR3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=WSGOgYof5zx97uh93mP4iafHX/TZimTqtJrcYINeol8=;
	b=TmDIGxSxxghEe+gQpRHRBDaXyQd9WDcfx95ea21rXu9I62mqkl1eRd4DEr/ULXHUFCUt
	 KY5LhC7wg0x1X85iyDePlgDnmfNtThsBrWlVWOu99kp8VxiLO0xpNqfgIKERWBREb+w/E
	 9ni4UqkH/pRyXE7ui7FsaSklIJO4MWxKcbZP3sCIUHOyQKBG9HQUdJ0Ni9v0Rq90T9RlR
	 /doBsJESerABQdBpINBhlQvgzIKZZ1h7is4a8WXPXf0k/RiyE7IFOawGwnwIpnXIE2vve
	 t+uybVXYl0jxGf1XDDA0Lazk42u8Urdd4auPu9yip1i2AReF3GGs48lTkbrvEpzDlzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DA80sa7V;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F05606A32C
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 11:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F05606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DA80sa7V
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so232488f8f.1
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 03:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796038132; x=1796642932; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WSGOgYof5zx97uh93mP4iafHX/TZimTqtJrcYINeol8=;
        b=DA80sa7Va5c2htIAicSf43nWsnXgmBtXFQ8JpSIt5twpDd43Nu8HHYiKVkcqvsFRSt
         S1dAnoaLCRaprFnMOD3QbgL2+6Zsh/WWnNgO1VGg8ToxmksYuvSpoQj7dgDS40dUW8Gi
         kn2ZFbOeONd60oYMghKrg+0BETeZGi9Sv2h56H692EvTc2ykyiGfHsII3aqhm2MCOugA
         H2/UZjYKZtR2u1adzgJ7yB6y2xDjx9rkfo7yELK06qugOm/nOAWT0HhPKF66r7XN8ikD
         Yxs4GwVYr7Ui+LnaVbUq2Z8nqlMYevo4N+/r6xpqx9YvbHzggI/RgXAx0rUaPQykrke4
         n7Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038132; x=1796642932;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WSGOgYof5zx97uh93mP4iafHX/TZimTqtJrcYINeol8=;
        b=wPLAh2gJvYjj2ARqdih3d+XX3G22M/0yPSEUWfhgjqu9CyOn4ibodOL9pD4BBnY2je
         bJSKEEX29kyHgNbp7+Ut7a1NJbpm+WaYrtKSvTQ3A2QisMOdWTnBEluWpKy3R+O9VwSE
         ZAr9upVStOD905nOBaaGgFyVN42ZOAiG7Q23wc9y96Fa61KbZWinxbzxydXfUMWJzEma
         /zTrBznXZH4rodoHnxadROkSv4nIb9aVT8SJ94Nop55LUrbZrJKGlWVEfK3pJomjIbqu
         l+NL0F3pS64PF/YWJfQHu7joxzuI8RqePiIwG59gseirORszIaDPyWs7WiyL4qnXn4ME
         r4VA==
X-Forwarded-Encrypted: i=1; AL+hErEDE/cUcHYqkzZP9a0DWB9GALKnY0oh8ZGfGljXcxSMQY6ShTwi+Fz1nceNTVG27VGdfAwFO1opvcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LzZ6xP9vSGpvHjJiaH/tbIblcnOochDmF0EbsG8z1VD3i40CJ
	xHB4W3VacvJY1ozobQ3i2Flsc1l9YlzTg8ZY0V4yjoqbHD9bqohQiDEx
X-Gm-Gg: AZFdTZcqeqWkfBSEOtVwP1SCbW7Q4na4xwpkXHjD/DwN4kuqPbHTXxJH90FpUL69Jqj
	NY1SqQ1ob0CJAtxy1TuadTA/oeJUKDetPugY829AZCqnIL7Y40BBInWh1CUuvtprzZFxO9uc+XY
	f3TaGuouo5bAcZt0eMhGrIUETiKTJwCI5rKsqFFtdlU0GCa4XWbAZYqIob+vnxCX+lIi5rL0YdC
	1AbN2xS0dmrH3sDI8ejSdXT5/ZF4eueOVRVYoq7Jepv4MNDNvHaWtReUZQdLRDn9duGN9yDg1Ul
	eL0Sw0VB8i0XkqGY/zxEmTvBrvnKYLUSijWj/5AVM7ss1ceBKNsmEafunRu2Xr1eqmqkOLkZPpI
	ME+XyUbEPw37LERKlzfrctGdwqbLqQmk5Qksm/Khe2r2/7u+Rn8RflJ5Y8zeI4BJzQvJNqXLxtP
	fwnrqGgS/t6/CcuJynRqwHeWsdfasx64bgtlA3M3YTLffQHQIwbxv8q/02y7Zm37K5UEwij5/le
	h84ZwMEJbZf9sy6+72leY0zaB+DKrGY8MYy8u1iEk0X53vCUowmLy8c5qsVupXf9e8Nb7GTVTy1
	ojsQIfKC4W9W+pqn0GVM6ECwNoL4kc2EMgI2kvujRwiWGkO0RiKfiYGHpJycdg==
X-Received: by 2002:a05:6000:4812:b0:4a7:9630:7b32 with SMTP id ffacd0b85a97d-4abb5518569mr61864693f8f.46.1796038131388;
        Mon, 30 Nov 2026 03:28:51 -0800 (PST)
Received: from localhost (mob-176-246-23-99.net.vodafone.it. [176.246.23.99])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm79994679f8f.21.2026.11.30.03.28.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:28:50 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=ade08181a66d2eab782f01e3aa043828b94f2b70700ec0dadfa7fedff355;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 12:28:48 +0100
Message-Id: <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
In-Reply-To: <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>

--ade08181a66d2eab782f01e3aa043828b94f2b70700ec0dadfa7fedff355
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 12:23 PM CET, koraynilay wrote:
> On Mon Nov 30, 2026 at 1:00 AM CET, Amir Goldstein wrote:
>> On Sun, Nov 29, 2026 at 10:44=E2=80=AFPM koraynilay <koray.fra@gmail.com=
> wrote:
>>>
>>> On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
>>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmail.c=
om> wrote:
>>> >>
>>> >> Add read-write and read-only masks to the fileattr API to let
>>> >> filesystems advertise their support for specific xflags, like
>>> >> statx.stx_attributes_mask, and to let userspace specify only which
>>> >> xflags it wants to change without needing a RMW cycle.
>>> >>
>>> >> The masks have the following semantics:
>>> >> - read-write mask:
>>> >>   * for filesystems: advertise which xflags they support changing
>>> >>   * for userspace:   specify which xflags it wants to modify
>>> >> - read-only mask:
>>> >>   * for filesystems: advertise which xflags they support only readin=
g
>>> >>   * for userspace:   ignored
>>> >>
>>> >> And they should be filled according to the following:
>>> >> - GET:
>>> >>   each filesystem that wants to implement this new API fills the mas=
ks
>>> >>   according to its supported read-write and read-only xflags,
>>> >>   then:
>>> >>   * for boolean xflags: it fills fsx_xflags with the current on-disk=
 value;
>>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and t=
he
>>> >>     xflag value in the struct field;
>>> >> - SET:
>>> >>   userspace fills the rw_mask with the bits of the xflags it wants t=
o
>>> >>   change, then:
>>> >>   * for boolean xflags: it provides the xflag value as a bit in fa_x=
flags;
>>> >>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and th=
en
>>> >>     provides the value in the struct field; if the xflag bit is set =
to 0
>>> >>     instead, this informs the kernel to unset/clear that value.
>>> >>
>>> >> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to stru=
ct
>>> >> file_attr, both __u64 to match fa_xflags' size, and bump
>>> >> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>>> >>
>>> >> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pass
>>> >> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use mas=
ks,
>>> >> otherwise normal RMW semantics are used.
>>> >>
>>> >> Add equivalent masks and a has_masks selector to struct file_kattr, =
set
>>> >> according to AT_FILEATTR_MASKS, so we can know when a user of this A=
PI
>>> >> (userspace or filesystem) supports them.
>>> >>
>>> >> If AT_FILEATTR_MASKS is not specified:
>>> >> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and strip=
 new
>>> >>   xflags added in or after VER1, so older programs doing RMW don't p=
ass
>>> >>   them back on SET;
>>> >> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask or
>>> >>   fa_xflags_ro_mask is non-zero; if they're zero, convert the input =
as
>>> >>   necessary for masks filesystem or do normal RMW for non-masks
>>> >>   filesystems.
>>> >>
>>> >> If AT_FILEATTR_MASKS is specified:
>>> >> - on GET: if the filesystem supports masks, they will be filled,
>>> >>   otherwise they will be zero, either way return the full struct;
>>> >> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op afte=
r
>>> >>   permission and support checks; if it's non-zero, convert the input=
 as
>>> >>   necessary for non-masks filesystems or pass the input directly to =
the
>>> >>   filesystem if it supports masks.
>>> >>
>>> >> To make both non-masks and masks programs interact correctly with bo=
th
>>> >> non-masks and masks filesystems, add:
>>> >> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>>> >>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>>> >>   vice-versa, returning only the converted bitmask;
>>> >> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): convert
>>> >>   between non-masks read-modify-write API and masks API.
>>> >>
>>> >> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow userspa=
ce
>>> >> to set the Project ID using file_[gs]etattr() by leveraging the new
>>> >> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
>>> >> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
>>> >> FS_XFLAGS_MASK) to support new xflags and use it to validate/clamp b=
oth
>>> >> the {fa,fsx}_xflags fields and the masks.
>>> >>
>>> >> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
>>> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>> >>
>>> >> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1.5
>>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>>> >> ---
>> ...
>>> >> +/*
>>> >> + * Convert RMW input format without masks, coming from userspace, t=
o input
>>> >> + * format with masks, for filesystems that already support masks.
>>> >> + */
>>> >
>>> > Sorry I am not fond of this terminology as well
>>> > It's not like the new API cannot be used RMW style.
>>> > I suggest to stick with plain boring converter names like
>>> > fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
>>> > comment below.
>>>
>>> I really don't like v0_to_v1 or similar, because it's not informative o=
n
>>> what it's doing IMO.
>>>
>>
>> Fair enough.
>>
>>> > It's not like the new API cannot be used RMW style.
>>>
>>> If the new API is used RMW style, it will still have masks tho, so if
>>> userspace does a read-modify-write cycle using masks, the semantics of
>>> the action would change from "I read the old file, I'll change only wha=
t
>>> I want, then I'll persist the changes" to "I read the old file; now I
>>> want to write all the flags and each needs to have this value".
>>>
>>> In my mind at least.
>>>
>>
>> I could not understand why _set_rmw_to_mask() is a good
>> representation of what it is doing.
>>
>> Please see this code for example and say if it reads better:
>>
>>         if (fa->use_masks && !old_ma->accepts_masks)
>>                 return fileattr_set_apply_masks(fa, old_ma);
>>
>>         if (!fa->use_masks && old_ma->accepts_masks)
>>                 return fileattr_set_derive_masks(fa, old_ma);
>>
>
> You mean mask_to_rmw =3D apply_masks and rmw_to_mask =3D derive_masks rig=
ht?
>
> Considering it wasn't as immediate to me which corresponded to which,
> I'm not sure ahah.
> Once I understood which is which though (since the ifs are also inverted
> I think) I can see why you thought of apply (derive is more explicit).

And I forgot to give another possible example:

fileattr_set_to_masks();
fileattr_set_from_masks();

which is not the best but it's clear enough I think.

> btw my current code uses get_only_mask, so it's more explicit that
> filesystem that fully switch to masks keep that as false:
>
> @@ -389,15 +391,17 @@ static int fileattr_set_mask_to_rmw(struct file_kat=
tr *fa,
>  static int fileattr_set_convert(struct file_kattr *fa,
>  				const struct file_kattr *old_ma)
>  {
> +	bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_masks;
> +
>  	if (fa->has_masks) {
> -		if (!old_ma->has_masks)
> +		if (!fs_has_masks)
>  			return fileattr_set_mask_to_rmw(fa, old_ma);
> =20
>  		/* Both have masks, pass the request through. */
>  		return 0;
>  	}
> =20
> -	if (old_ma->has_masks)
> +	if (fs_has_masks)
>  		return fileattr_set_rmw_to_mask(fa, old_ma);
> =20
>  	fa->fsx_xflags_rw_mask =3D 0;
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..1c24de0ded1c 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,13 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks */
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for
> +				   in-kernel calls (set, only in) */
> +	bool	get_only_masks:1;/* Temporary. Filesystem doesn't actually
> +				    support masks yet, but wants to support
> +				    read-only / get-only xflags like
> +				    MAYSHAREEXTENT or BTIME */
>  };
>
>
>> ...
>>
>>> >> + * Handle converting between RMW and masks formats based on userspa=
ce and
>>> >> + * filesystem support.
>>> >> + * Preserve unchanged bits from old_ma.
>>> >> + */
>>> >> +static int fileattr_set_convert(struct file_kattr *fa,
>>> >> +                               const struct file_kattr *old_ma)
>>> >> +{
>>> >> +       if (fa->has_masks) {
>>> >> +               if (!old_ma->has_masks)
>>> >> +                       return fileattr_set_mask_to_rmw(fa, old_ma);
>>> >> +
>>> >> +               /* Both have masks, pass the request through. */
>>> >> +               return 0;
>>> >
>>> > This is where the single has_masks bites twice.
>>> >
>>> > fa->has_masks is supposed to mean "caller specified AT_FILEATTR_MASKS=
",
>>> > but for in-kernel get+modify+set callers (ovl_copy_fileattr(),
>>> > ksmbd_vfs_set_compression()) it was set by vfs_fileattr_get() of a fs
>>> > that reports masks, so their legacy requests are passed through as
>>> > masked requests instead of going through rmw_to_mask().
>>> >
>>> > For ksmbd over ntfs, FS_COMPR_FL is not in the rw mask, so it is
>>> > silently ignored instead of failing with -EOPNOTSUPP as ksmbd expects=
.
>>> >
>>> > old_ma->has_masks is used as "fs accepts masks in set", but it really
>>> > means "fs reports masks in get", which is the problem Lauri reported
>>> > for ocfs2.
>>> >
>>> > As I wrote in reply to Lauri, these should be three different
>>> > properties:
>>> > - caller has specified masks (AT_FILEATTR_MASKS =3D> has_masks)
>>> > - fs reported masks in get (masks_valid?)
>>> > - fs can accept masks in set (accepts_masks?)
>>> >
>>> > That last hint is the one that would help Lauri's case and read-only
>>> > btime and it remains vfs internal, not exposed to userspace for now.
>>> >
>>> > Note that, as you have seen for yourself in the FUSE bug that you
>>> > fixed, overloading the _valid hints for both directions was a source
>>> > of bugs. If the _valid hints were split into hints from the caller an=
d
>>> > hints from the filesystem, things might have been less confusing
>>> > (but you don't need to change that now).
>>>
>>> I thought about this for the past few hours.
>>>
>>> For the 2nd field, I chose use_masks:
>>>
>>>   bool  has_masks:1;    /* struct has valid masks (get, only out) */
>>>   bool  use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but for
>>>                            in-kernel calls (set, only in) */
>>
>> ok.
>>
>>>
>>> (current WIP diff [1])
>>>
>>> While I don't like much having a 3rd flag for SETFLAGS (hence my commen=
t
>>> above the EOPNOTSUPP return), I gave a quick look at ocfs2's code, and =
I
>>> can see how it could be not so trivial to switch to xflags (especially
>>> the testing), so I can convince myself it's fine if it's a temporary
>>> field before this is finished:
>>> > The long term goal is for all fs methods to be converted to deal only
>>> > with the canonical masked format, so they don't need to carry legacy
>>> > code and all conversions will be done in the vfs.  A fs should accept
>>> > masks in set only when all its writable flags can be expressed with x=
flags,
>>> > which may require adding new xflags first (e.g. DIRSYNC).
>>> (Which means it will become a permanent field, but anyway)
>>>
>>>
>>
>> Converting all fs is going to be a long mission.
>> There is no guarantee if and when this will happen.
>> I think that Lauri's request for ocfs2 is very reasonable
>> and we need to find an acceptable way to address it.
>
> Yeah, I can see that now.
>
>>
>>> >> +       }
>>> >> +
>>> >> +       if (old_ma->has_masks)
>>> >> +               return fileattr_set_rmw_to_mask(fa, old_ma);
>>> >> +
>>> >> +       fa->fsx_xflags_rw_mask =3D 0;
>>> >> +
>>> >> +       /* Initialize missing bits from old_ma. */
>>> >> +       if (fa->flags_valid) {
>>> >> +               /* FS_IOC_SETFLAGS */
>>> >> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FS_XFLAG_C=
OMMON;
>>> >> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>>> >> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>>> >> +               fa->fsx_projid =3D old_ma->fsx_projid;
>>> >> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>>> >> +       } else {
>>> >> +               /* FS_IOC_FSSETXATTR or file_setattr without AT_FILE=
ATTR_MASKS */
>>> >> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>>> >> +       }
>>> >> +
>>> >> +       return 0;
>>> >> +}
>>> >> +
>>> >>  /*
>>> >>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS valu=
es and reject
>>> >>   * any invalid configurations.
>>> >> @@ -185,17 +420,27 @@ static int fileattr_set_prepare(struct inode *=
inode,
>>> >>                               const struct file_kattr *old_ma,
>>> >>                               struct file_kattr *fa)
>>> >>  {
>>> >> +       u32 rw_user_mask =3D fa->has_masks ?
>>> >> +                          fa->fsx_xflags_rw_mask : FS_FILE_ATTR_XFL=
AGS_MASK;
>>> >> +       u32 changed =3D 0;
>>> >>         int err;
>>> >>
>>> >> +       if (fa->has_masks && (rw_user_mask & ~old_ma->fsx_xflags_rw_=
mask))
>>> >> +               return -EOPNOTSUPP;
>>> >> +
>>> >> +       changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & rw_user_=
mask;
>>> >> +
>>> >>         /*
>>> >>          * The IMMUTABLE and APPEND_ONLY flags can only be changed b=
y
>>> >>          * the relevant capability.
>>> >>          */
>>> >> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTAB=
LE_FL) &&
>>> >> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>>> >>             !capable(CAP_LINUX_IMMUTABLE))
>>> >>                 return -EPERM;
>>> >>
>>> >> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->f=
lags);
>>> >> +       err =3D fscrypt_prepare_setflags(inode,
>>> >> +                                      xflags_to_flags(old_ma->fsx_x=
flags),
>>> >> +                                      xflags_to_flags(fa->fsx_xflag=
s));
>>> >>         if (err)
>>> >>                 return err;
>>> >>
>>> >> @@ -204,21 +449,21 @@ static int fileattr_set_prepare(struct inode *=
inode,
>>> >>          * namespace. Enforce that restriction only if we are trying=
 to change
>>> >>          * the quota ID state. Everything else is allowed in user na=
mespaces.
>>> >>          */
>>> >> -       if (current_user_ns() !=3D &init_user_ns) {
>>> >> -               if (old_ma->fsx_projid !=3D fa->fsx_projid)
>>> >> -                       return -EINVAL;
>>> >> -               if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
>>> >> -                               FS_XFLAG_PROJINHERIT)
>>> >> +       if ((rw_user_mask & FS_XFLAG_PROJID) &&
>>> >> +           old_ma->fsx_projid !=3D fa->fsx_projid) {
>>> >> +               /* Caller is not allowed to change the project ID. *=
/
>>> >> +               if (current_user_ns() !=3D &init_user_ns)
>>> >>                         return -EINVAL;
>>> >> -       } else {
>>> >>                 /*
>>> >>                  * Caller is allowed to change the project ID. If it=
 is being
>>> >>                  * changed, make sure that the new value is valid.
>>> >>                  */
>>> >> -               if (old_ma->fsx_projid !=3D fa->fsx_projid &&
>>> >> -                   !projid_valid(make_kprojid(&init_user_ns, fa->fs=
x_projid)))
>>> >> +               if (!projid_valid(make_kprojid(&init_user_ns, fa->fs=
x_projid)))
>>> >>                         return -EINVAL;
>>> >>         }
>>> >> +       if ((changed & FS_XFLAG_PROJINHERIT) &&
>>> >> +           current_user_ns() !=3D &init_user_ns)
>>> >> +               return -EINVAL;
>>> >>
>>> >>         /* Check extent size hints. */
>>> >>         if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i=
_mode))
>>> >> @@ -250,6 +495,13 @@ static int fileattr_set_prepare(struct inode *i=
node,
>>> >>                 fa->fsx_xflags &=3D ~(FS_XFLAG_EXTSIZE | FS_XFLAG_EX=
TSZINHERIT);
>>> >>         if (fa->fsx_cowextsize =3D=3D 0)
>>> >>                 fa->fsx_xflags &=3D ~FS_XFLAG_COWEXTSIZE;
>>> >> +       /*
>>> >> +        * No need for projid here, because
>>> >> +        *  (xflags & PROJID) && (rw_user_mask & PROJID) && fsx_proj=
id =3D=3D 0
>>> >> +        * should give the same result as
>>> >> +        * !(xflags & PROJID) && (rw_user_mask & PROJID) && fsx_proj=
id >=3D 0.
>>> >> +        * but it depends on how each filesystem wants to implement =
it.
>>> >> +        */
>>> >>
>>> >>         return 0;
>>> >>  }
>>> >> @@ -283,21 +535,17 @@ int vfs_fileattr_set(const struct mnt_idmap *i=
dmap, struct dentry *dentry,
>>> >>         if (!inode_owner_or_capable(idmap, inode))
>>> >>                 return -EPERM;
>>> >>
>>> >> +       if (fa->has_masks && !fa->fsx_xflags_rw_mask)
>>> >> +               return 0;
>>> >> +
>>> >
>>> > I understand the logic behind zero rw_mask means do nothing,
>>> > but it looks to me like setting a trap for programs that read from
>>> > old fs (zero rw_mask) and set the same fa blob to new fs.
>>> >
>>> > It is a variant of the caution clause in your patch 5 doc.
>>> >
>>> > IMO, AT_FILEATTR_MASKS should treat zero rw_masks as EINVAL.
>>>
>>> Yeah, that is probably better in the end.
>>>
>>> > Alternatively, I hate to change everything again, but maybe we made
>>> > a bad choice with AT_FILEATTR_MASKS, because using
>>> > FS_XFLAG_HASMASKS may have been better for all the
>>> > backup/sync cases?
>>> > I leave it up to you if you want to explore this alley.
>>>
>>> Eh, unless I missed something, when I was thinking about using
>>> FS_XFLAG_HASMASKS, either we use it like AT_FILEATTR_MASKS rn and strip
>>> it before calling vfs_fileattr_g/set, so it wouldn't make sense even
>>> adding it vs keeping AT_FILEATTR_MASKS, or we use it instead of
>>> has_masks, but since it would be in fa/fsx_xflags, it would then be a
>>> nightmare to do operations/checks on the actual flags, since the
>>> FS_XFLAG_HASMASKS bit would alway be one (when using masks).
>>>
>>> So I think it's fine to just return -EINVAL on 0 rw_mask, the only use
>>> case I can think of where using 0 as rw_mask would make sense is probin=
g
>>> the fs for support/permissions.
>>>
>>
>> good.
>>
>>> >
>>> >>         inode_lock(inode);
>>> >>         err =3D vfs_fileattr_get(dentry, &old_ma);
>>> >>         if (err)
>>> >>                 goto out;
>>> >>
>>> >> -       /* initialize missing bits from old_ma */
>>> >
>>> > Is this comment not still relevant in this context after get of old_m=
a?
>>>
>>> Yes, but I think it's better to keep it on above the same if (which is
>>> why I copied it to set_convert along with the if).
>>>
>>
>> ok.
>>
>> ...
>>> >> +/* Flags only for fa_ fields */
>>> >> +#define FS_FILE_ATTR_XFLAGS_MASK \
>>> >> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
>>> >
>>> > I think these two similarly named constants will be confusing
>>> > for coders and reviewers and the special-casing of PROJID is
>>> > a pain for documentation.
>>> >
>>> > How about FS_XFLAGS_VER[01]_MASK?
>>> > Do not define FS_XFLAGS_MASK so each macro
>>> > user will need to be converted to use the correct macro.
>>> >
>>> > Using alias FS_XFLAGS_LATEST_MASK could read nicely
>>> > in some common helpers, e.g.:
>>> >
>>> >         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
>>> >         return 0;
>>> >
>>> > explicit VER1 could read nicer in other helpers, e.g.
>>> >
>>> >         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLAGS_=
VER0_MASK;
>>>
>>> Hmm, I don't think I like this approach too much, since right now my
>>> thinking for FS_XFLAGS_MASK is
>>>
>>> "mask of only the already existing xflags + any xflag being added from
>>> the FS_*_FL counterpart"
>>>
>>> while FS_FILE_ATTR_XFLAGS_MASK is
>>>
>>> "FS_XFLAGS_MASK + all the future xflags that will be added (like
>>> MAYSHARE and BTIME)"
>>
>> Ok, but "only the already existing xflags" is a cyclic definition
>> or it depends on a specific point in time or uapi version/flavor.
>> How can this documentation avoid from going stale?
>> I am open to seeing what you come up with.
>
> Oh that is just my interpretation, with "currently" I meant right now,
> november 2026, not also in the future.
>
>>
>> I suggest FS_XFLAGS_FSXATTR_MASK for the flags supported via the
>> old ioctl api and v0 and FS_XFLAGS_FILE_ATTR_MASK for the flags supporte=
d
>> (now and future) via the latest syscall api.
>
> Oh yes that's a good idea, tho it would also need to be documented that
> it can be expanded with FS_*_FL counterparts.
>
>>>
>>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK, my
>>> concern is that it may break programs, even tho fsx_xflags is already
>>> expected to grow (as per your 276e136bff7e ("fs: prepare for extending
>>> file_get/setattr()")).
>>>
>>
>> I am too concerned that this would break programs.
>
> Hmm, I'll ask the robot a bit about solutions to this, but...
> what about adding an exception for PROJID that it must never be set in
> fsx_xflags and only used in rw_mask (so for chattr -p)?
>
> Thanks,
> koraynilay
>
>> Thanks,
>> Amir.



--ade08181a66d2eab782f01e3aa043828b94f2b70700ec0dadfa7fedff355
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaw1d8AAKCRA0bnTtJTDo
OHLsAP4hoYhc+D4f8HgQGp9tNzZDuWjxSxNSzoCqV6uTh/YoJwEA6SsPTj3n+I/w
bA1GedmwSv+BdZCzfh1myA+Yf4yF9wc=
=qXCx
-----END PGP SIGNATURE-----

--ade08181a66d2eab782f01e3aa043828b94f2b70700ec0dadfa7fedff355--
