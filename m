Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833440;
	b=XxskqF2CkJLNiXWfeec4RxOVFqf5xc6X5DrYopSPMWLn5U+juWDKhrVy+ay412+qjqit
	 Ml9nlkydF11gWBZlgdRYefUOVO4zmuX0sS07AlB/+B74QaqIx+xFchx+uGMawCYI9vMk5
	 7H15uzwrIMyESNsGvGktTs3zw6YwTgRxsFs21qGLAuqpgTnXXzXG0J0BNwmFnm1xXpdPL
	 XMTjl/L+RzvRDzWFUYayaDkO206t785r13N+fb9cxfbbL52JBJdpPET3Zd06tyaFEm7za
	 qcNJznv35f5TQy+g3dHIEiwAgQLG8i7AEbG8j8Q9lVmQalxsKGTVwVrrB7ehMbf2znA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
	b=EC0RkGYnDSsBl7I+hh7t89oP+D343Ak/dptKea1V5j//z5/oSUSfskZO+DaVvxlfEWGD
	 fijLruiTJ9hULthqykmv9W6UjMVfXJno4U5pIJgezXi2Pg3SfPuK8sZ0tqGt7f+BfG2vo
	 RPHKJpfg6rX1kYK3DkHFcS4ze+yFL/WfaXzxq+XnjUEslBwjmR6xO3omeG3bTTphONyG1
	 2fcftyEuykD9ey1t56+N3sFQhqNvOoMIkMOyQbOJ8Lu1TLP0gu1lm5kvOkaVozzGyQHu4
	 uwff5ubNZC0eDAZ5odozRWghm8v+AaCg1VbvjdV2PwlEz1I0v5NM9JKGFH42UGTaXvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF826606A692
	for <linux-nfs@vger.kernel.org>; Wed,  9 Dec 2026 16:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF826606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwxaKbcg
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c84abcb549so974977f8f.1
        for <linux-nfs@vger.kernel.org>; Wed, 09 Dec 2026 08:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796833438; x=1797438238; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=xwxaKbcgNsdoV0ttnCYPuE+P4Y0lDLzVVUmwzEu5xuej0dG2HXPyt+ut8AFBHvB6gX
         1Dp27AVUQUkKjevE+hMpftOjZR9Z5L0K7kGsQYYIkq7x7aTha4cBfd2kN5zavFBB4Qg3
         0s5LsiNSSPRomppjv0RNU8k8qz433LZCSpr/SBNVlSnbZ0LU8rVtjKLH/j/UaVdqbS56
         WDePJwsuaArLrRXj/kl0Z24mwF+dnujDStrtsVlaSaYOFznZeTJbEi6YYztovJrhPEP2
         bR7noIDbSC3+8KOdhIbsOdUNZQ1cj1RS2SfhHzx9uIK6UQ1lhw3YAHV2IC2iI/u+lXDO
         8PYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833438; x=1797438238;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2k9pJSe6wUL9gUhTYLLW0cUoAKx3Mjo7B0ga3z/8y2c=;
        b=AfU6aBNGVJSbQUrFbVWJ2DdHtXatOQ9fnP2uN6CHFYlVwTDqyrWvXNVknYuJMtwNI9
         ZoBH0ZJkScnXYd58TdBgoXdtuqBtU2Oa8kLgwdXaIHrlRV6ArxKfG4ISW5jDZ8U8pdqo
         z/u3oDCqgYBZ1lWl7QFZkq0V+UoqWg/YDrEKqbaMsgXXWtsQieJ+AbAlYO3AaM5ZyWGw
         B5+EvLkgZJ4sXg6rknWlG1C0WsgxcJIAMZHsw7jiQ5kgWnrIfLwClBQ77s0LC25ErH4w
         lYeuQVwMvG+rZa2MTXdrJs99/vkrS14itpvY4uKk4s3ncPjIOTUc3Np1oImaGnOWgZKT
         vJCA==
X-Forwarded-Encrypted: i=1; AL+hErF7uIzamUOKIw715PuxsBbl7olZzEjhaw7/sgervLD74JNbXKxryGChlV5LpgPaBtMi8sy+pOhRhFk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiFW+8idvp/iZUHgJtaifsZpBT2Ylzjl+BFPO51jLmZdYmrGHk
	bdNFCX2SVfmJ7P3WyygoP8GRXSv59o8GmTYovTEkug+ncm0jkEFeFZ+L
X-Gm-Gg: AZFdTZegK+xWMQyqBps3wBGJ7pfIx3R5iguEhmYNJuD35I8M5Vu2uJ0rxH4SIq/CybL
	iSh7Ap4NToiFXQZ9oUiSlQZ3B8HtLf0rXVuN+rkiMaL6TRT5DGhFUx6rZpnDAISIWhEOHRH4dyF
	rrg4vcnHwUkAQPYhU0LD3DQwtUfQ3Zlr/68XbocrlWeTP7tRkwk91CIgoPHKYcSkwOWXVJfjQ7j
	0AgHwCGalZoFSNIsseY2h8d+up5WcnO1JOSGNCrz6nUuwYoT/K2qkXjaHbJWOE+pM7bX5dMka7X
	EFeiaa5Kot5tslL3Qd/zPfP5p2BZPvL0SD0epJ1aE1ChZ1iVmXq6/cRqjrAHHKpVwC5z7kI3vMf
	CL0W5jY3OZ33qSCUOSbUizUmJhoTry4DGxd2AtDRb/M8DLcKq2rSooWrPHoI2cvkqdsrQE5SEc5
	fvDUg9M2EmM4Q0Un8MugZoN+egGgjd5DQH8KImr2/oLS8dkvCwmb/Nf9Oeuh9I/K34/45wN0bK9
	I/VE5B0IMUBM+KYRUyjCBXf6LMIa+qfcY8Te2Sn4mcxTtTMgX1y2i3IK/kySlRzxAfu4hxvr1DX
	1fxiTeq9jllJ7SXElHB0nDxxUb1B1XJsXaVI2iocv/hv5IN1
X-Received: by 2002:a05:6000:2c13:b0:4c1:4d45:f5e6 with SMTP id ffacd0b85a97d-4e04adeb5a1mr5922464f8f.12.1796833438001;
        Wed, 09 Dec 2026 08:23:58 -0800 (PST)
Received: from localhost ([130.192.98.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298ad703sm7056162f8f.47.2026.12.09.08.23.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:23:57 -0800 (PST)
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
 boundary=a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Wed, 09 Dec 2026 17:23:52 +0100
Message-Id: <DNGCAJF95Z8V.20AQS0J7XWI04@gmail.com>
To: "Chuck Lever" <cel@kernel.org>, "koraynilay" <koray.fra@gmail.com>,
 "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>,
 "Paulo Alcantara" <pc@manguebit.org>, "Jonathan Corbet" <corbet@lwn.net>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner"
 <brauner@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>, "Miklos
 Szeredi" <miklos@szeredi.hu>
Cc: "Eric Biggers" <ebiggers@kernel.org>, "Theodore Tso" <tytso@mit.edu>,
 "Jaegeuk Kim" <jaegeuk@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Jeff
 Layton" <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>, <linux-cifs@vger.kernel.org>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the
 fileattr API
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Wed Dec 9, 2026 at 5:11 PM CET, Chuck Lever wrote:
>
>
> On Wed, Dec 9, 2026, at 9:39 AM, koraynilay wrote:
>
>> (NOTE: the v8 and v7 changes are just copy-pasted from the individual
>> patches, so please read them there)
[...]
>> - put FS_XFLAG_COMPR in FS_XFLAG_RDONLY_MASK only (keep FS_XFLAG_ENCRYPT
>>   in both FS_XFLAG_COMMON and FS_XFLAG_RDONLY_MASK);
>> - update ntfs_fileattr_set() to apply only bits selected in
>>   fsx_xflags_rw_mask;
>
> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
>> 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>> 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to th=
e fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>
>
>> Documentation/filesystems/fileattr.rst | 496 +++++++++++++++++++++++++
>> Documentation/filesystems/index.rst    |   1 +
>> Documentation/filesystems/vfs.rst      |  20 +-
>> fs/ecryptfs/inode.c                    |  13 +-
>> fs/file_attr.c                         | 392 ++++++++++++++++---
>> fs/ntfs/file.c                         |  98 ++---
>> fs/overlayfs/copy_up.c                 |   2 +-
>> fs/overlayfs/inode.c                   |   7 +-
>> fs/smb/client/cifsfs.c                 |   4 +-
>> include/linux/fileattr.h               | 136 ++++++-
>> include/uapi/linux/fcntl.h             |   6 +
>> include/uapi/linux/fs.h                |  38 +-
>> 12 files changed, 1090 insertions(+), 123 deletions(-)
>> create mode 100644 Documentation/filesystems/fileattr.rst
>
> It's not clear to me why linux-nfs@ is Cc'd on this series. I
> encourage you to trim your To: and Cc: list to include only
> those who truly need to review the proposed changes.
>
> Please be courteous.

Yes, I'm sorry.

(I kept nfs because I had it in the first version, but I'll remove it and
trim the cc/to list.)

Thanks,
koraynilay

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRJ2XvJtXGwULYEerQ0bnTtJTDoOAUCaxmAmAAKCRA0bnTtJTDo
ODDZAP0X1/n3LPhU5i1r8F+74bdO+yONlTFnULzzcH0aNAEe2QEAz4+aAa6C0x48
gApHXuTfusafbbzyi2ytXq0vWmYYMAI=
=TPi/
-----END PGP SIGNATURE-----

--a41f656d99443a4f28365f10aa50161e9f38d4a5a06dc8ab9a07fc66fd7d--
