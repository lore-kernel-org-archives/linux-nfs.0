Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341062;
	b=Q9rnvkzjAwghkYbT0qM4BuuFQmnD6szK8qO9A5w2ciKfsfiOcqT8pBb8nzoc320/ZPsi
	 RIe6gAFYy10XPUVzjpCnvIea7uzRQYXo8dNyhI4+vFoDBg9n0lSOHuDUTZmH2TKT/Vv5r
	 Nhz7JjBVD7iJxeFDGFKM7aGu0ZCoc2x0w7VzWew51QxLtP8wdCzD02h4g3huCZKj+bX6w
	 +eAtwCr5FRW0kfOgU/Af3Mfbj/+elPs8PaDBX25lC8N7Kwa+d0XwLwp80VS8Xr7u+3yrp
	 39r5ZW29XLNQ5Ube/0wSFVwDYcdoh6/GnVXHf1J8O9brPiCo8HdX9mkd9dDUnXyed4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341062;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=hyxA8cq82+x2Lvsqv9Ogl9nd3m3ALtVmALqnqXJiByk=;
	b=QgW97wbLy1LP90CSsnmJdekzBRXMrPEJqyPT9T8W/eyWpvTtMPMt8QqonrQsv1IDSTsA
	 vPtY2nRMXDvTW88QS44B9/8leCI8Z8xjzHT5LpSplt46HdFc2sPLwwR3Jrp6stM+NBpI4
	 5K7Ki0ANCenLksZ8N8/J+C0jVGFkx6+NhkSRo8OO4w5+ki5Mr99ESAu8zMCfCUmm1PKOs
	 lznk1iTi+qYkwLkl7LinsswPSATANDBvqFSxskn5I2hG6555OxtoP5g78osbJudYGdh/p
	 fmKRRCGOd2CXk5ck70LELQ88RvOHoyQ6OM4qw/A2x6R+0RR8aHEaEFgbyXh2HXd90tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFHXE8oc;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 959F1606A333
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 23:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 959F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qFHXE8oc
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so321261f8f.1
        for <linux-nfs@vger.kernel.org>; Thu, 03 Dec 2026 15:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796341060; x=1796945860; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hyxA8cq82+x2Lvsqv9Ogl9nd3m3ALtVmALqnqXJiByk=;
        b=qFHXE8oc5K3+BVwVmbzDyD0lprZ9VVfWGFywRb/Jw3wTppLTAsz5KtacO9pGXgi+DX
         6GH/TcrHYIqrZR1iHBiCAPm0YbU9oHjIfj4TJDgy8CCHU80s79jeWHBoeFnSWQ/ljeou
         Iy3yylZQ778l4QUFzfT+tBPlWxuFK0J0tSw2q1XyLC47i8VKDEvVzIkZE4FUaB9OQhuE
         pF4XPJT4DdU07n8F5E8ZBus7gjFOsbta5cJEDT2ZxNfSFBlAMcqPZqsu6lLBpiiKlX6e
         N5Ld0IgZ085MK66VWYXZ9ECB6pZXNXohbn+WUnH0+GdJ8tKM8sdLPEAEmc5cld/pFCgT
         jchg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341060; x=1796945860;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hyxA8cq82+x2Lvsqv9Ogl9nd3m3ALtVmALqnqXJiByk=;
        b=TAGnAnUAecH7rDidnqEbXGxRFvUVvs2SkzuLlRqvZOoJp/SFhBpKrAN/kHLRkqwIuf
         FhNbri5A+Hb9PT36zYt9FkSYtZqlsF2HcWjNwbI7NCJMEy5tXpalePIp3RH0syeqPBup
         j6MLNEbUyKyTkRvsxY60a77joEQ+xTPNeKL9/tv5pZnUJpAVh9NMUmNLoPQB5Ox9yQOg
         1Nct0WSt6NpTmt21E1fIGEr9xjHP2jBzZmkao6P6FcJFWdK4qiBLwTLUgQg2JuQKOnCL
         KYYDPiiqWH3OY/P4drp3uLYJaBxxpieDXDxi5UgQHWva2gFdL6TODtisCksjXDKBfqDC
         GvtA==
X-Forwarded-Encrypted: i=1; AL+hErFW5oXDH8vWAnl5NCS0nD5RldjvZl8oj2VslzApL1jT8zL5buN9X9KkHvcT3UjNay9ZIUnTDJES5yM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2GKORszGgem9YU/cTPuur1G5IcFS8zc3/K4whI5XNVojLaD48
	yeMxNgLq2fxQ4q9ZZhnOkJA3u3qlyJGgPB1m5LRwvdplk9Ot1PYYVx8q
X-Gm-Gg: AZFdTZc/E9fppkYZ96J9YW9/7QawxKGY2F4uq6bmpT9k9ooqoicX158PfinXaGRuXoG
	RJ1GhSUpD6MJ2bscincxGth0TNZrmkQ2St6vMfmMuixx0om5Xu+/T/eiy0gqLxlOx1jMzWxH4bl
	dn9DYWSu3QWg7ERlWMpnUI4tndddj3VsiliPkz2j1dG3H7j3/Ahnj51gbm3jQMvgZ7iEd/5DkPx
	W4nG7h9WjeausTee/hWg6asM3CpmXO/LtS02Hukqy96RiGCyIwXL729a1xIrt1nvRwEtxMU00EC
	Al8IzSv/gDLzy3j9j3xhIobA69feKwnzfilhA4S9s9dl9i25IUrFajLoKpdPwrA+Bw3de1NER+o
	bjoqImJEOR3z7nEPw6PW+azK67bKQ0MhgmwPYPqm5/bU1gsxopsZ9K7o6VRmtgf3jpQ1/ueAX6f
	IMwMQDEvZghLd1wFV8OUfWO6XAMQJ1SFOsOLL7cLPO7w7D/qjccwqTBfU1dU82NZHw+eBRUaIMu
	vHxHx7SopVeG3GuqebbkrV6z4FLQmud8iD/170Oixmnl2hoOBV/X7p0DBtYeS/2+RpGWqjJeO1c
	MsiD2P4AeOo6cNx4b4QRPflueec=
X-Received: by 2002:a05:6000:4b10:b0:48f:d7cd:a5ac with SMTP id ffacd0b85a97d-4d1dd2ba135mr778746f8f.0.1796341059884;
        Thu, 03 Dec 2026 15:37:39 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm1492263f8f.31.2026.12.03.15.37.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 15:37:39 -0800 (PST)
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
 boundary=130edb789a255da3dad06ee7e98bd1cf77bce52e12c6538a251300d7fdde;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 00:37:37 +0100
Message-Id: <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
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
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>

--130edb789a255da3dad06ee7e98bd1cf77bce52e12c6538a251300d7fdde
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
> On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
>> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
>> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.c=
om> wrote:
>> >>>
>> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
>> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmai=
l.com> wrote:
>> ...
>> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
>> >>> >> ++------------------------+--------------------------------+
>> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
>> >>> >> ++------------------------+--------------------------------+
>> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
>> >>> >> ++------------------------+--------------------------------+
>> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
>> >>> >> ++------------------------+--------------------------------+
>> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
>> >>> >> ++------------------------+--------------------------------+
>> >>> >
>> >>> > Still very much not happy about this section.
>> >>> > How about merging only some of it with with XFLAGS table above
>> >>> > For example:
>> >>> >
>> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fl=
ags mode  | Description and Constraints                           |
>> >>> > ...
>> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-=
insensitive lookups.                             |
>> >>> >> ++--------------------------------+------------+--------+--------=
-----------------------------------------------+
>> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case =
not preserved in directory lookups.              |
>> >>> >> ++--------------------------------+------------+--------+--------=
-----------------------------------------------+
>> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proj=
ect ID value flag (VER1).                         |
>> >>> >> +|                                |            |        | Updates=
 require ``init_user_ns``.                     |
>> >>> >> ++--------------------------------+------------+--------+--------=
-----------------------------------------------+
>> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compr=
essed file flag.                                 |
>> >>> >> ++--------------------------------+------------+--------+--------=
-----------------------------------------------+
>> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encryp=
ted file flag (fscrypt). Read-only.             |
>> >>> >> ++--------------------------------+------------+--------+--------=
-----------------------------------------------+
>> >>>
>> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column s=
o we
>> >>
>> >> Yes.
>> >>
>> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and =
have
>> >>> only 1 table instead of 2?
>> >>
>> >> One table, yes.
>> >> Writing all the flags there like this and their hex values:
>> >>
>> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
>> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
>> >>
>> >> I think it's just silly and has no place in this doc.
>> >
>> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-=
masks/fileattr
>> > (don't mind the unclear writing in the note above it, I haven't read i=
t
>> > manually yet)
>
> In my eyes it is ugly, because it looks like a page from a spec, which
> is not what
> this doc is about, but I can get over it if it means so much to you.
>
> How exactly is this:
>
>  | ``NOCOMP``       |   -   | RW  |  ....
>  +------------------------+-----+-------+--------------------------------=
-----------------------+
>   | ``COMPR``          | RO | RW  | Compressed file flag.
>
> Less informative than your expanded form?
>
> As a design/overview doc, what is missing to you when you read this?

A way to see, at a glance, which flags already got converted to xflags
and which not.
While I like this because it's informative, thinking about it it would
be pretty useful for the
> Please document the rule that a filesystem should accept masks on set
> only after all of its writable FS_*_FL flags have xflag counterparts,
> because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> EOPNOTSUPP. Until then, use get_only_masks.
part from the first email, so developers can see how many of their flags
need to be converted and decide if it's worth the effort or not.

This way they don't have to grep around and still not be 100% sure (or
they just make their LLM generate a table like this).

> As a design/overview doc
Personally I don't mind if it's in this exact doc or not, but if not,
where would we put it?

(I am also totally fine with keeping 1 general table like this
>  | ``NOCOMP``       |   -   | RW  |  ....
>  +------------------------+-----+-------+--------------------------------=
-----------------------+
>   | ``COMPR``          | RO | RW  | Compressed file flag.
and have the table with only the conversions by itself (like in this
patch).)

Thanks,
koraynilay

> Thanks,
> Amir.



--130edb789a255da3dad06ee7e98bd1cf77bce52e12c6538a251300d7fdde
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxH9QQAKCRDmj22qf5IG
XJjCAQCXK9QUeiDEwlcmix5XWbZ+P4xK5w2djQZ2PFmbe7NhbQD/dvkXoNbGb69x
PlzjIV8I+ldpi7xYZ5aV4fvPI1MvKA0=
=9Oda
-----END PGP SIGNATURE-----

--130edb789a255da3dad06ee7e98bd1cf77bce52e12c6538a251300d7fdde--
