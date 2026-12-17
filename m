Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527865;
	b=PiWSQkCMSTzFCpyXejCwaBULuWP44oU25BMwLocz3AKkC+O6fwekV2ekT4PLmDkgWvz1
	 aJ5qDIBtXurspVZ8L1C27MQqz/9mJiN0NyHVurg2OotfHV5LJQRiGWEdkqZhXdiDkqtsP
	 Y5ymrsy0fEBHu0NxYhzKJphaBXsCNj2UszAB8nQuF9yceaq+MfnemQReCSBxP5elCyKPl
	 feBPzHaN+/3wRcrOM4ZaiZmWRNCj+Q2dqhCUA818gAM4WL9nHHoLL+Xl+Ep7m2uMrydvA
	 U1rRE9DbngGG4yPlAmxldZUFztX9H/f4zo2Jno3NEhSrQVBzvaKYReblMDI91CX5tlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527865;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=HDCjZrIZ0XNvtQZuzpw+AhsKCE2FHf7DXfx347P6V24=;
	b=MVbKQhX07rshy+4dHyejFjR3FIgX9KRqvuIjYhlovqI1529bjVeTLCzdaT2CrVwobziY
	 96ajefx6GP+FcUsaw9OtA0W8MO2hcdY8vGvmFhFglHrQaLj6gQIIEdB9QvTw0QvGRBwfu
	 33TrOQGvF3jVkZ6ixAyjsKfo6yFdKGvEEzKGBdWxLVSKjMKIpt/BOZADCrFnClRNNU0+1
	 TFLRaObSlBOI+5SX/xC324ttSKB5XT/8GJ/wq+R3YScJeeP3ifrZeAW+IOl2IkbRWJhR3
	 bYkct+NlCOa/AYrdPCrGfFeG6EqdWzsF5TM3Sz+P+L9t1Z18GhlcLRNROG0hRBcac0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnb5FO11;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF94C606A33E;
	Thu, 17 Dec 2026 17:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gnb5FO11
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12ABF1F000DA;
	Thu, 17 Dec 2026 17:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527865;
	bh=HDCjZrIZ0XNvtQZuzpw+AhsKCE2FHf7DXfx347P6V24=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=gnb5FO11pHbrbObGXTkWDvpF4bfrT09nOeWN3R8NJFAPTLFMr4t3jifYi8Q02XbeF
	 MFQcAUsj2EEv97mV+J9GW+AhEU4SgpZL9Ercstc7dY6tsXlW0AlB5/BJGmCEDv7Wsk
	 3KaWblQdnFGjvzUpv2e6Hy06PCmhCHNl4UrC3ZITa6Z4xQicX9H3AeNUFzCzwRewQq
	 PmaBtuSpcwjCV2fZct1duuvyLgHAIhNXGbO70ZlnSebjSpSGVMLvYb5zNxxm37HhxA
	 hb8B8b3CDkWBK6+Fo22IgEr0NB+9VEZMJZ7i7iYHg3BHNE/OKm4jVhAB46L3Bjdvp2
	 DkspFvlPtBn5Q==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 59F77F40067;
	Thu, 17 Dec 2026 12:17:44 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 17 Dec 2026 12:17:44 -0500
X-ME-Sender: <xms:OBkka015HyHkicSnZpfpHpJhfiPVCVPquLoMLL0MQaz9vuQeEg_HNg>
    <xme:OBkka56n7NVDtJAvZUG_3w2SX1gLPs51OP35qTVaAlw6netQF8cVZCIJNkboElnCO
    LyGNX1qRuA1WQFrJoI11e3i4GyI8BwKK865AXZAYWpLGsoixQqHsJrC>
X-ME-Proxy-Cause: dmFkZTEX0KAlqW13pQo9TJwuMPp87bwL7QY+9vdYJ26eyuAPJEoZxlzCoVS6UYi4EJ4OMx
    7LnyZ3l5hHvVNkhByWmPJVWcJ9GA5c5K8I17IM6ZzCNZCX4c6SNdRjgYqXZuHZuByqkD6L
    gQOlzKUkkgC/Ey6owNyzN2PU+z3zuDD0HoRG4wPYlGOWNJx1WyFKyJDH4hnhI/kMr7+XXk
    NtqotoxkSYbNKYTAfVQVK1blKCWA7zEcP8IHtONJft1b6hf9Of4M44/aBQ/kcn8gpbYyh6
    7e4zIa4ZsTIZmyCKZ3jpHzanCi/Kz3eKkGP5bfYhrZAC9GcOpEzBnox0nOvmdRJRJrrMZr
    niLBEO1ky4d2N/vAXEUDE2o3geqrs086NFqwye2CV9OeowTctr0Yyo5iAYuhLxkaFR45j0
    zCfD6UDAMEvDw/QY+rDaoxkgeX3+gJmcfOnzh96PXX2VsxKpjHmZjmju4GhuW9c4S0V+Sm
    BR8nyYbS3v35UR3YNiHPWXgxg5msBoJ7BsXKbdq66k2pJ4474S+5LLbllu/jxTbNgqWfpz
    sax0VB6bTKYndlG7Zv9Py4YCVe505sqUkKRzJV4A0OIil6qfMwjwMbznA/3OkIx6yted08
    OxtYAeMXBZ469Zryvpl+Fv1SKUY3H162TYKw3wvZdXWJWh7hfTjC3SPjBO+w
X-ME-Proxy: <xmx:OBkka2sKIWbhNZzGUTlQxqfrxMJ6ke_iKjxYk1dpxNeXznLLbqjkSA>
    <xmx:OBkka2Jqt7KFURn67o-twWq2rlb1H7PBs93rhm8sixyiKaxGq5Ak2A>
    <xmx:OBkka4YKxPzMp9AJt5hN2DBx4GobPgGE1KTLJk5a4_vs3ERkmYx4hw>
    <xmx:OBkka8J6nUV8MKtXF87EoIZV3smgZEGBmD7Et6XwubYbRPE2XsouNA>
    <xmx:OBkkaxqwztFdFrfgNf5C90y6VTEJKMdR8CtAyDdOORDUkB3KN7R0FqwX>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 2ED44780070; Thu, 17 Dec 2026 12:17:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AlO5iCh8tmMk
Date: Thu, 17 Dec 2026 12:17:24 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Takeshi Nishimura" <takeshi.nishimura.linux@gmail.com>,
 "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: "Jeff Layton" <jlayton@kernel.org>, linux-nfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>,
 "Trond Myklebust" <trondmy@kernel.org>, "Anna Schumaker" <anna@kernel.org>,
 "Andreas Gruenbacher" <agruenba@redhat.com>,
 "J. Bruce Fields" <bfields@fieldses.org>
Message-Id: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
In-Reply-To: 
 <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org>
 <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable



On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowr=
abbit.org> wrote:
>>
>> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
>> > It might be more palatable to do this with export_operations instea=
d of
>> > inode_operations. This mainly be of interest to nfsd anyway.
>>
>> Thank you for reading it. For these three patches on their own, I thi=
nk
>> you are right: nfsd is the only caller, and an export operation would=
 do.
>>
>> I went with inode operations because of what I would like to send aft=
er
>> this. One part has the VFS present system.nfs4_acl and its dacl and s=
acl
>> siblings from the same operations, so a local nfs4_getfacl sees what a
>> client sees. The other has setattr_prepare() ask the filesystem, rath=
er
>> than the owner check, whether a chmod or chown is allowed when its ACL
>> says so. AFS-style directory ACLs are the case I have in front of me:
>> there a writer of the directory may chmod a file it does not own. Both
>> need the inode, not the export.
>>
>> If you would rather keep it to nfsd until those are worth discussing,=
 I
>> can rework this round around export_operations.
>>
>> > Quite a few sashiko comments on this, fwiw. You should probably hav=
e a
>> > look.
>>
>> Thanks, I am going through them. Some are real, the ACL cache on the
>> client in particular, and I will fix those before the next posting.
>>
>> > The main question I have is what your use case is. What are you
>> > planning to do with this?
>> >
>> > Are you reexporting NFS from a 3rd party server with nfsd and want =
to
>> > pass through native v4 ACLs? Or are you doing this to get access to
>> > native v4 acls with an out-of-tree filesystem like ZFS?
>>
>> The second. What I want is ZFS with its native ACLs exported by nfsd,

A similar mechanism has already been proposed:

https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.=
org/

And NAK'd:

https://lore.kernel.org/linux-nfs/abAb8NYJECfXkRLg@infradead.org/

I don't necessarily agree that Linux NFSD is better off without an NFSv4
ACL bypass, but a NAK is a NAK.


> Please add Linux NTFS here too.

Please do not add NTFS. As far as I am aware, Windows ACLs are not
compatible with NFSv4 ACLs. Adding NTFS here would make this mechanism
more complex and wouldn't fix the ACL rewriting needed to make that
work anyway.


--=20
Chuck Lever
