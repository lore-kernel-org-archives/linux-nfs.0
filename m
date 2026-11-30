Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059334;
	b=MVBgxIXr/KdOSZmvgoqiRcyTn4mqaFfhOQpsxPnR+Qb7KI4P7w9dUpAZPNELGCFJaqR3
	 3LqQmSXTBtokWbaTsmi6RZnVVX8QJjKHpehUddaKVM+QUtTmVXrpMW8q6mhPF3NXXDHjF
	 4gwOYj3Nycl83SpsZRKh00s2BmIvwwHg4qi3s93oIkc9Maw+uoT+MUbkqZDo2awlLri+h
	 EL14zI9SWwwgPrw0rc9OJJtNzimjEAyC6aG9EmyI7TW7M9jjyUuUyIpedfSLp+N41WFuW
	 f/gnfz4hNbC3d+sx5q8xYBTyPRjK6yNskbT7f8aGCIpcx6Za/ZfARmFI1GI2PMbzhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=Uf0ZYDnkPyjVogY2Eqy/PIeNIVYePaDpU5z6auBlanQ=;
	b=kHk8S+I6QYySkWYn90KldukoEw5myFLLi8x4UTvoBoHcKY7FCg3hl9nZHMYp8SDqNcsO
	 WTcypUq1SEzUySi9Sx0SbnGj+xLXCqWocptFl2eIAFuWr+RHuKtWXrNgZVPcACz4B7Bzs
	 Rm06sKxb2IFL23cl8TMStChMeCMF7HA96CBarVUdB3ROyFxBO3Pq8O0IMR3p7b+JmDQlR
	 iNmjJCa42BSbD08w65ez6dkVJgxS0TZjvXmb2fXZ4J63zFvOhDjepdmeJaLMsgbeNXXbN
	 e7BqyOZo6Fu8BubKyudJWyeMQ6Ay46ppPTYrs2M+lPtwKnuxHK8QMP3c65nNAfIdOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoC3jVKi;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B1B60A2615
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 17:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B1B60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoC3jVKi
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so84219395e9.2
        for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 09:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059332; x=1796664132; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Uf0ZYDnkPyjVogY2Eqy/PIeNIVYePaDpU5z6auBlanQ=;
        b=GoC3jVKi7UHOclTD0GxlP3s4QVuUb2N1/Jw25/hs+hH6bNhHgARXLy8aadvTB1IeVF
         Z3tKxSiiRDYkFwNGsFiGTPOFRCRKm22J4um/Qk5k9+vHG1aX/3uVhZN7TzH31EURO6GC
         JSS7lW855TRI4MPimhw4PWxVJmW13TinLLZqVqHkvl2kxzbRYv2Z5oPpqJre97jdml8z
         Prfr3hEjrZF1qWjiwXLvBYHQ+eDB847zqQsuHVgxzWQHo5MN0VhMIJerkXaeqxhf7NX9
         v4S/7GNBKQHnq90JkV99RLCAu4XrYvWP7+6GCV0tTL9aYUfvO1/x/oLQReVXZMH7Db31
         Kwwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059332; x=1796664132;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uf0ZYDnkPyjVogY2Eqy/PIeNIVYePaDpU5z6auBlanQ=;
        b=sifyUynar4VqLlWh4omAjx9uNxpc3VjKcG1RzzNjn9BKThQw9AkMFMc68gwomhcYnw
         lDhwdiXfU29DojNDZlZlZqOdEedNCP7O5lkzrEkVQnFomsZI2hOLwiAQVyI35kevqR6d
         9MA82+8Sm+9UylqeBFZm5XVTrFW/cA5cvcSp+hLXCtjNw5W+AN4FbxLD5XM25N3HOT6c
         QL3ofmgQ2TKQmyEN5h/jdNygEVI2ykJC4KMA4/EkEOF0IdaKwGcC8ZQJISHQ/R2t52zu
         kbqQleJWY0d8QB4eH/7bz73Z6yu12lfnYwk7fgsVRNRdjhZwB38EQduKiXgAHcGW292i
         7olA==
X-Forwarded-Encrypted: i=1; AL+hErEMoDKHzk5uo03P9ryDuSt9/1QnvXeHggACXa+pGKih6PuBfRiEx9Rl+6zBnMQVA4B7gBYSKnxOTkM=@vger.kernel.org
X-Gm-Message-State: APuU4Z85tVqKLnbeKiiIRKJi1cc7a8V5753Y51ewUVcrBczUFhvBlfGn
	alPirtHs71b4xwJ/wFyeCwmptWd2xL0+9HsPecCgcHo5At6UKtwWIiMg
X-Gm-Gg: AZFdTZdN09Vy1ozn67WzZ0hk7fNgZ2B2kVko5LPci4YBal5PfwqiGsWZq5EiiPUpAGd
	zdiq76iFM0X/oN/beHQeTyd1cD1y4FjGhtCSxR677qEKcvc8qdTwMc9/htDHLXnl1Y3DFYxAqGT
	+KRI+DDt6pjWPAsBK0RL/odNqUhwpgdBQPVGt4lvkoHLOEKgcQMaLNEl0L8cdEUd/Ekiz/rbb7J
	4J0KvsM7z0tyyLzKXHCo58AB16w9cdplcc9tGZRxYvGLGvShENxG23Eb7m8cBUQcXeBgf/U7UWf
	51f8c8hrd2fszoIjdfKza92R6exe4p3QhsF1W6wNOqz73VucmEWbSpTpmMObeD/94yBwNhixHnt
	0CTMw2G8oPtUQ3KERM1Jir40ip8CES3CJ/ldfdR5V3MjBuVRz/2Wo8vFPcjiCSxyfQSY15H6F+O
	lLymwfU7f3pkOthXpQb31q9SaExiVzVYqhpGlDu6WPMLqtoXoU84getTI4ktCEP1bpHfpzzhT0v
	vpFXDoypOHF/6GQRvzF93/O1NHUM7t0JlMRCFswGgnD9da7ovv7iPjAV9QAstaC/QRIJzDoTWCu
	ykHU7NBLDj58euwbmMqzuUi7aA0=
X-Received: by 2002:a05:600c:5309:b0:4bb:62d5:4ab1 with SMTP id 5b1f17b1804b1-4bb88924a5bmr672078175e9.33.1796059331452;
        Mon, 30 Nov 2026 09:22:11 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm51789065f8f.19.2026.11.30.09.22.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:22:10 -0800 (PST)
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
 boundary=8316e0cf3d85ad20b1c2699bffe2b30014aa59051b7c5849a0f8eefa4832;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 18:22:06 +0100
Message-Id: <DN8PW80456E4.2VGKHJYNQRGJX@gmail.com>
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
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
 <CAOQ4uxhb3bfsctKMtNZMEx35ofBw6rzsLP8SiX27TroscuQeTw@mail.gmail.com>
 <DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com>
 <DN8IDPJTPASJ.26LBOB3ISEKXT@gmail.com>
 <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxjaUDL3psCOP0Lekrr-RoLL1j3g15OZNUWPaZ0EAo_YbQ@mail.gmail.com>

--8316e0cf3d85ad20b1c2699bffe2b30014aa59051b7c5849a0f8eefa4832
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 4:53 PM CET, Amir Goldstein wrote:
> On Mon, Nov 30, 2026 at 12:28=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
>>
>> On Mon Nov 30, 2026 at 12:23 PM CET, koraynilay wrote:
>> > On Mon Nov 30, 2026 at 1:00 AM CET, Amir Goldstein wrote:
>> >> On Sun, Nov 29, 2026 at 10:44=E2=80=AFPM koraynilay <koray.fra@gmail.=
com> wrote:
>> >>>
>> >>> On Sun Nov 29, 2026 at 3:23 PM CET, Amir Goldstein wrote:
>> >>> > On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM koraynilay <koray.fra@gmai=
l.com> wrote:
>> >>> >>
>> >>> >> Add read-write and read-only masks to the fileattr API to let
>> >>> >> filesystems advertise their support for specific xflags, like
>> >>> >> statx.stx_attributes_mask, and to let userspace specify only whic=
h
>> >>> >> xflags it wants to change without needing a RMW cycle.
>> >>> >>
>> >>> >> The masks have the following semantics:
>> >>> >> - read-write mask:
>> >>> >>   * for filesystems: advertise which xflags they support changing
>> >>> >>   * for userspace:   specify which xflags it wants to modify
>> >>> >> - read-only mask:
>> >>> >>   * for filesystems: advertise which xflags they support only rea=
ding
>> >>> >>   * for userspace:   ignored
>> >>> >>
>> >>> >> And they should be filled according to the following:
>> >>> >> - GET:
>> >>> >>   each filesystem that wants to implement this new API fills the =
masks
>> >>> >>   according to its supported read-write and read-only xflags,
>> >>> >>   then:
>> >>> >>   * for boolean xflags: it fills fsx_xflags with the current on-d=
isk value;
>> >>> >>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags an=
d the
>> >>> >>     xflag value in the struct field;
>> >>> >> - SET:
>> >>> >>   userspace fills the rw_mask with the bits of the xflags it want=
s to
>> >>> >>   change, then:
>> >>> >>   * for boolean xflags: it provides the xflag value as a bit in f=
a_xflags;
>> >>> >>   * for value xflags: it sets the xflag bit to 1 in fa_xflags and=
 then
>> >>> >>     provides the value in the struct field; if the xflag bit is s=
et to 0
>> >>> >>     instead, this informs the kernel to unset/clear that value.
>> >>> >>
>> >>> >> To achieve this, add fa_xflags_rw_mask and fa_xflags_ro_mask to s=
truct
>> >>> >> file_attr, both __u64 to match fa_xflags' size, and bump
>> >>> >> FILE_ATTR_SIZE_LATEST to FILE_ATTR_SIZE_VER1.
>> >>> >>
>> >>> >> Add AT_FILEATTR_MASKS at_flags option that userspace needs to pas=
s
>> >>> >> (with usize >=3D FILE_ATTR_SIZE_VER1) in order to be able to use =
masks,
>> >>> >> otherwise normal RMW semantics are used.
>> >>> >>
>> >>> >> Add equivalent masks and a has_masks selector to struct file_katt=
r, set
>> >>> >> according to AT_FILEATTR_MASKS, so we can know when a user of thi=
s API
>> >>> >> (userspace or filesystem) supports them.
>> >>> >>
>> >>> >> If AT_FILEATTR_MASKS is not specified:
>> >>> >> - on GET: set fa_xflags_rw_mask and fa_xflags_ro_mask to 0 and st=
rip new
>> >>> >>   xflags added in or after VER1, so older programs doing RMW don'=
t pass
>> >>> >>   them back on SET;
>> >>> >> - on SET: reject the operation with -EINVAL if fa_xflags_rw_mask =
or
>> >>> >>   fa_xflags_ro_mask is non-zero; if they're zero, convert the inp=
ut as
>> >>> >>   necessary for masks filesystem or do normal RMW for non-masks
>> >>> >>   filesystems.
>> >>> >>
>> >>> >> If AT_FILEATTR_MASKS is specified:
>> >>> >> - on GET: if the filesystem supports masks, they will be filled,
>> >>> >>   otherwise they will be zero, either way return the full struct;
>> >>> >> - on SET: with fa_xflags_rw_mask =3D 0, return early as a no-op a=
fter
>> >>> >>   permission and support checks; if it's non-zero, convert the in=
put as
>> >>> >>   necessary for non-masks filesystems or pass the input directly =
to the
>> >>> >>   filesystem if it supports masks.
>> >>> >>
>> >>> >> To make both non-masks and masks programs interact correctly with=
 both
>> >>> >> non-masks and masks filesystems, add:
>> >>> >> - xflags_to_flags() / flags_to_xflags(): use fileattr_fill_*() to
>> >>> >>   convert FS_XFLAG_* xflags to their FS_*_FL flag counterpart and
>> >>> >>   vice-versa, returning only the converted bitmask;
>> >>> >> - fileattr_set_mask_to_rmw() / fileattr_set_rmw_to_mask(): conver=
t
>> >>> >>   between non-masks read-modify-write API and masks API.
>> >>> >>
>> >>> >> Furthermore, add the missing FS_XFLAG_PROJID xflag, to allow user=
space
>> >>> >> to set the Project ID using file_[gs]etattr() by leveraging the n=
ew
>> >>> >> masks. In order to prevent FS_IOC_FSSETXATTR from accepting
>> >>> >> FS_XFLAG_PROJID, add FS_FILE_ATTR_XFLAGS_MASK (superset of
>> >>> >> FS_XFLAGS_MASK) to support new xflags and use it to validate/clam=
p both
>> >>> >> the {fa,fsx}_xflags fields and the masks.
>> >>> >>
>> >>> >> Finally, move FILE_ATTR_SIZE_* constants from the user-facing
>> >>> >> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>> >>> >>
>> >>> >> Assisted-by: Gemini:3.8-flash Gemini:4-hydrogen antigravity-cli-1=
.5
>> >>> >> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> >>> >> ---
>> >> ...
>> >>> >> +/*
>> >>> >> + * Convert RMW input format without masks, coming from userspace=
, to input
>> >>> >> + * format with masks, for filesystems that already support masks=
.
>> >>> >> + */
>> >>> >
>> >>> > Sorry I am not fond of this terminology as well
>> >>> > It's not like the new API cannot be used RMW style.
>> >>> > I suggest to stick with plain boring converter names like
>> >>> > fileattr_set_v0_to_v1() similar to FS_XFLAGS_VER[01]_MASK
>> >>> > comment below.
>> >>>
>> >>> I really don't like v0_to_v1 or similar, because it's not informativ=
e on
>> >>> what it's doing IMO.
>> >>>
>> >>
>> >> Fair enough.
>> >>
>> >>> > It's not like the new API cannot be used RMW style.
>> >>>
>> >>> If the new API is used RMW style, it will still have masks tho, so i=
f
>> >>> userspace does a read-modify-write cycle using masks, the semantics =
of
>> >>> the action would change from "I read the old file, I'll change only =
what
>> >>> I want, then I'll persist the changes" to "I read the old file; now =
I
>> >>> want to write all the flags and each needs to have this value".
>> >>>
>> >>> In my mind at least.
>> >>>
>> >>
>> >> I could not understand why _set_rmw_to_mask() is a good
>> >> representation of what it is doing.
>> >>
>> >> Please see this code for example and say if it reads better:
>> >>
>> >>         if (fa->use_masks && !old_ma->accepts_masks)
>> >>                 return fileattr_set_apply_masks(fa, old_ma);
>> >>
>> >>         if (!fa->use_masks && old_ma->accepts_masks)
>> >>                 return fileattr_set_derive_masks(fa, old_ma);
>> >>
>> >
>> > You mean mask_to_rmw =3D apply_masks and rmw_to_mask =3D derive_masks =
right?
>
> Right. you can only apply masks if you have them
> but you can derive the masks from other bits if you don't.

Hmm, fair.

>> >
>> > Considering it wasn't as immediate to me which corresponded to which,
>> > I'm not sure ahah.
>> > Once I understood which is which though (since the ifs are also invert=
ed
>> > I think) I can see why you thought of apply (derive is more explicit).
>>
>> And I forgot to give another possible example:
>>
>> fileattr_set_to_masks();
>> fileattr_set_from_masks();
>>
>> which is not the best but it's clear enough I think.
>
> Fine by me. _masks was always the clear part.
> It's the _rmw part that I had a problem with.
> Let's see:
>
>      if (!fs_has_masks)
>                 return fileattr_set_from_masks(fa, old_ma);
>
>      if (fs_has_masks)
>                return fileattr_set_to_masks(fa, old_ma);
>
> Right? not the best, but fine by me.

Yes, not as explicit as rmw_to_mask imo, but understandable enough, I'll
try it out and if I find anything better I'll update you.

>>
>> > btw my current code uses get_only_mask, so it's more explicit that
>> > filesystem that fully switch to masks keep that as false:
>> >
>> > @@ -389,15 +391,17 @@ static int fileattr_set_mask_to_rmw(struct file_=
kattr *fa,
>> >  static int fileattr_set_convert(struct file_kattr *fa,
>> >                               const struct file_kattr *old_ma)
>> >  {
>> > +     bool fs_has_masks =3D old_ma->has_masks && !old_ma->get_only_mas=
ks;
>> > +
>> >       if (fa->has_masks) {
>> > -             if (!old_ma->has_masks)
>> > +             if (!fs_has_masks)
>> >                       return fileattr_set_mask_to_rmw(fa, old_ma);
>> >
>> >               /* Both have masks, pass the request through. */
>> >               return 0;
>> >       }
>> >
>> > -     if (old_ma->has_masks)
>> > +     if (fs_has_masks)
>> >               return fileattr_set_rmw_to_mask(fa, old_ma);
>> >
>> >       fa->fsx_xflags_rw_mask =3D 0;
>> > diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> > index 9a8de4190133..1c24de0ded1c 100644
>> > --- a/include/linux/fileattr.h
>> > +++ b/include/linux/fileattr.h
>> > @@ -64,7 +64,13 @@ struct file_kattr {
>> >       /* selectors: */
>> >       bool    flags_valid:1;
>> >       bool    fsx_valid:1;
>> > -     bool    has_masks:1;
>> > +     bool    has_masks:1;    /* struct has valid masks */
>> > +     bool    use_masks:1;    /* equivalent to AT_FILEATTR_MASKS but f=
or
>> > +                                in-kernel calls (set, only in) */
>> > +     bool    get_only_masks:1;/* Temporary. Filesystem doesn't actual=
ly
>
> If we want to be more honest I would say Transitional: ...

Oh, yeah.

>> > +                                 support masks yet, but wants to supp=
ort
>> > +                                 read-only / get-only xflags like
>> > +                                 MAYSHAREEXTENT or BTIME */
>
> First of all, documenting future flags here is a bit questionable
> but I think you can skip the example.
>
> Also, it is not really about read-only xflags, those exist already
> it's about the xflags_ro_mask, so maybe
> "Transitional: filesystem doesn't support xflags_rw_mask for set
> but does support xflags_ro_mask for get"?

Yes, this was just a temp comment for me, I'll change it before
submitting v4.

>
>> >>> >> +/* Flags only for fa_ fields */
>> >>> >> +#define FS_FILE_ATTR_XFLAGS_MASK \
>> >>> >> +       (FS_XFLAGS_MASK | FS_XFLAG_PROJID)
>> >>> >
>> >>> > I think these two similarly named constants will be confusing
>> >>> > for coders and reviewers and the special-casing of PROJID is
>> >>> > a pain for documentation.
>> >>> >
>> >>> > How about FS_XFLAGS_VER[01]_MASK?
>> >>> > Do not define FS_XFLAGS_MASK so each macro
>> >>> > user will need to be converted to use the correct macro.
>> >>> >
>> >>> > Using alias FS_XFLAGS_LATEST_MASK could read nicely
>> >>> > in some common helpers, e.g.:
>> >>> >
>> >>> >         fa->fsx_xflags &=3D FS_XFLAGS_LATEST_MASK;
>> >>> >         return 0;
>> >>> >
>> >>> > explicit VER1 could read nicer in other helpers, e.g.
>> >>> >
>> >>> >         u64 mask =3D fa->has_masks ? FS_XFLAGS_VER1_MASK : FS_XFLA=
GS_VER0_MASK;
>> >>>
>> >>> Hmm, I don't think I like this approach too much, since right now my
>> >>> thinking for FS_XFLAGS_MASK is
>> >>>
>> >>> "mask of only the already existing xflags + any xflag being added fr=
om
>> >>> the FS_*_FL counterpart"
>> >>>
>> >>> while FS_FILE_ATTR_XFLAGS_MASK is
>> >>>
>> >>> "FS_XFLAGS_MASK + all the future xflags that will be added (like
>> >>> MAYSHARE and BTIME)"
>> >>
>> >> Ok, but "only the already existing xflags" is a cyclic definition
>> >> or it depends on a specific point in time or uapi version/flavor.
>> >> How can this documentation avoid from going stale?
>> >> I am open to seeing what you come up with.
>> >
>> > Oh that is just my interpretation, with "currently" I meant right now,
>> > november 2026, not also in the future.
>> >
>> >>
>> >> I suggest FS_XFLAGS_FSXATTR_MASK for the flags supported via the
>> >> old ioctl api and v0 and FS_XFLAGS_FILE_ATTR_MASK for the flags suppo=
rted
>> >> (now and future) via the latest syscall api.
>> >
>> > Oh yes that's a good idea, tho it would also need to be documented tha=
t
>> > it can be expanded with FS_*_FL counterparts.
>> >
>
> Sure. If we manage to document the macros in a clear manner
> then all is good.

Yes.

>> >>>
>> >>> For PROJID, personally it could also just be put in FS_XFLAGS_MASK, =
my
>> >>> concern is that it may break programs, even tho fsx_xflags is alread=
y
>> >>> expected to grow (as per your 276e136bff7e ("fs: prepare for extendi=
ng
>> >>> file_get/setattr()")).
>> >>>
>> >>
>> >> I am too concerned that this would break programs.
>> >
>> > Hmm, I'll ask the robot a bit about solutions to this, but...
>> > what about adding an exception for PROJID that it must never be set in
>> > fsx_xflags and only used in rw_mask (so for chattr -p)?
>> >
>
> I don't think this is the answer. Let's see what the bot has to offer.

So the bot said that keeping PROJID outside of FS_FILE_ATTR_XFLAGS_MASK
is the best solution, and suggested adding

#define FS_XFLAGS_FSXATTR_RW_MASK \
	((FS_XFLAGS_FSXATTR_MASK & ~FS_XFLAG_RDONLY_MASK) | FS_XFLAG_PROJID)

to be used in the code/docs.
I'm not sure this is the best, but it would simplify reading the code.

Also, could we change FS_XFLAGS_FSXATTR_MASK to FS_XFLAGS_FSXATTR? (and
so also FS_XFLAGS_FSXATTR_RW)
And I'd also change FS_FILE_ATTR_XFLAGS_MASK to maybe only
FS_FILE_ATTR_MASK, so it's not too long.

And at this point, we should consider all _MASKs to be frozen and only
expand FS_FILE_ATTR_MASK, with the exception of converterd FS_*_FL
flags.

so:

FS_XFLAGS_FSXATTR would have the ones that are in right now + all new
FS_*_FL converted ones (same for RDONLY and COMMON, etc)

FS_FILE_ATTR_MASK would have all FS_XFLAGS_FSXATTR + all new ones
(MAYSHARE, BTIME, ...).

> Isn't PROJID in FS_XFLAGS_FILE_ATTR_MASK, but not in
> FS_XFLAGS_FSXATTR_MASK?
> Is there more to it than that?

Currently it's set like this, and there shouldn't be anything more to
it.

Thanks,
koraynilay

> Thanks,
> Amir.



--8316e0cf3d85ad20b1c2699bffe2b30014aa59051b7c5849a0f8eefa4832
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw2wvgAKCRDmj22qf5IG
XFUHAQC9S1gb8ia28RkLhp0N0CT+336eBsGiONisXZcWQbUHVAEA3JpCEcIR9juR
EpmsQL1oBP+WZeGKP4oBt+B9IwIxiwE=
=glGC
-----END PGP SIGNATURE-----

--8316e0cf3d85ad20b1c2699bffe2b30014aa59051b7c5849a0f8eefa4832--
