Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607096;
	b=1qLizCWMBbRhZexdj4C2OwYGMNOJZ9LQ+pQ3++GCAd0Psku7H1eOdkCJKwuOosNIsxSU
	 1o21+SfuNV5aaWNfdUa29SwX7vAy6cH4bLOXIWMFw6YnhS1afcgJAWT1i+o1M7UDtBm+Q
	 BsSWvReXbtqpleTj2B36hjsOy8TUIhT7di6UJhml8JmVGqTbM/mdHiYCI3B7h5FwwJ1IR
	 15FoLhg3doE+AvvIRHjsd+ftQo8MXi6+CqLpVUkD8E4mqxIw4RMjQJtalryqh3j0AwMqR
	 l7PiOhyPVxdlT3oyfqhXd+8LQMaXmevdIXAYFf6iWXlWC5J1bnY/npx1d7gLFS0sqDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607096;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=8xfIrkoEYHp3ELsx/wRoDRHd8lPmj9soYfe1WIiiDpc=;
	b=f8BJHp04LO4dcItZPDRvDNe/HPkZoTQtuxD55UAuwxk76wfQhv7f3VAoGECwPAIxdrSm
	 nAAQTvYDMB1KnUk73k6MfeJ1DpLpBEzXIsPip3igKQwb60GVSDJ7JlNQvCKtqWC5+lUOu
	 ai+rVtnutXgNf9TMBDnF+5ckZLcZUBxi9RXfLTUFRGoqpaNxTXh1rNhvxeu/Ay9vomKxW
	 7QrJ14pHQNaJT7T36hw8/e7SfVIfzUpXfsAwN2no5yt8ga1/n9TTlXNQ2n67Zwc59ayIu
	 h1taN8KRoPJXOMp6qYQkG7fwmdPeCM8yUFr5a+2i7LaubtxgvEaX3WXJwFObjKTd9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJPHM3Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADED606A686
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 15:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jfJPHM3Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31571F000DE;
	Fri, 18 Dec 2026 15:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607096;
	bh=8xfIrkoEYHp3ELsx/wRoDRHd8lPmj9soYfe1WIiiDpc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jfJPHM3Z3NG8aS+Ksh3VLNgUL2QqIx6BYbJ/IC0aOj/t/S303Vw1LzrYk+/IBUZ3T
	 rnqK1ikYteyZAAk9tcWV7AEouaHrPdsEFOhhUcUp2Hn3GQ4pNzVLkP2vWdBp43mcVF
	 xtpj1yTdO0ATTB0AUkZcmppsUu85W+UgA7qBsYKczdp493KW7PbrICH4oTSxt9yy36
	 P6bw613fJUeOpy+9NXt9AtgYdBz8PcfAyIh4aAcK8+UaGQPk5hlrog8u6t6uSTqCI9
	 rZoa+RUjtzm7NcevZhhv8ivB+F4cOXcZ+Ok9W5n4HBt1MsJJu7ZiuEBPB7HGYZBV/2
	 Au4oOGa9VB6IA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id D7B15F40067;
	Fri, 18 Dec 2026 10:18:14 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 10:18:14 -0500
X-ME-Sender: <xms:tk4la-XljeF6hM5jRi0NTze-PPc_WTqwcPBE0uFmJVCzJrFc1gs9Pw>
    <xme:tk4la1Z0oeaxRXovg1v90G2gOpEWkarh56qr-JvoHKQ4smXesVnDC7fjHhzwQbPK0
    WMBo2Jz3GCAIBdYy-59_Wt_TDNZY_6655eLrOiYQBFJyz30nlXWC-ia>
X-ME-Proxy-Cause: dmFkZTExvQ1PVTXocjzKwG7dz+x03RSsc+ZMgfKFBdF3aaiqOW9Ig9bPTwKRyC1kkkGLOn
    3WEz1wH0KJ6MZ3dMI5IS38lTjUUe6+p+DE2Kz3cl95JX26lmTv2QRl5uzJLbX/SloKgOLa
    GBLh+YGj4hyH+ubeAQa8UsgU5JpW9fQvYGKoXT72ldRPi+rc3gTaFqXl3Mp5QNPiJEsaOM
    c1Th0qY9s9ZtUBCWLEqdhCFDa+OZaFegeC3Od40+I9mkVo49z/GTvCGTZoT8jObuFheXRt
    NN0mknpZgzeVWJadEiZ9FIa2LKv5yavIIdW/g4g/rocoV1pngL98ZLadvd/bFTU/H/9uky
    i5ll+4hw6ibs12huG1SI/rWFWqI1ulwt/XvvhbfxbI/DFmtgmtnIrOmnxs5vbBWNBHa3Ye
    w2ZEHsk86V1tk8KXBDBIKNZtKO8hBAdPKYQkfCbAkxHG8ToVudlEEVc0DNWy6yj7o/C2e1
    c0cboixEC46Jl2hDJFSUbLjBhC+kkEu7w1LxlTOthsSsnguxKG/Ur15k6/kbMZ66grQL2W
    MR7ygNbb6ZrXvSGBX+9IRhtkYqfR7bLrgYsWPWougsmJ0AFsHBoqgAvTQyCwoW0GuerY4c
    iTmxs3zs5rEpP1YXMqa48WYGQyFGyxFCJ+g3w+V+4WWSeijeLdBz4597C4cQ
X-ME-Proxy: <xmx:tk4la6kF_zi4wlwqNlYrt-umX2ppm9p4JU0JXn_rPJkVGMIJu-ve9A>
    <xmx:tk4layT1GDuzE33BXFWezPkGaWbb4FbdvCFxW2V2XaEzBJ7tWK5wyA>
    <xmx:tk4la5W0FZTYrTnLueN3WIPCdOre7sch5owcVPUsTbRBL0Bx43-eKg>
    <xmx:tk4la2Koo7R1tTdUHL5lCJ_YHkJB9JNNzkClnEaPwVDzRGAWl5g1Tg>
    <xmx:tk4la5329Jw1QtnMrMywd0KpYCE8Z4NS8HB-W6CGFgEKDgDGX8Vc2qu7>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id B66CF780070; Fri, 18 Dec 2026 10:18:14 -0500 (EST)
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
X-ThreadId: A76Lf7sXhiFN
Date: Fri, 18 Dec 2026 10:17:54 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Greg KH" <greg@kroah.com>, "Mike Snitzer" <snitzer@kernel.org>
Cc: stable@vger.kernel.org, linux-nfs@vger.kernel.org,
 "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>
Message-Id: <93c8176f-7d08-4c26-9c87-f814d89e3eb3@app.fastmail.com>
In-Reply-To: <8032ac28-50bd-4fef-831b-b3f63c14c45e@app.fastmail.com>
References: <20261217204309.93718-1-snitzer@kernel.org>
 <2026121807-body-wildcat-dfd2@gregkh>
 <8032ac28-50bd-4fef-831b-b3f63c14c45e@app.fastmail.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] NFSD: Fix a dentry reference leak in
 nfsd_unlink()
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Fri, Dec 18, 2026, at 10:12 AM, Chuck Lever wrote:
> On Fri, Dec 18, 2026, at 2:50 AM, Greg KH wrote:
>> On Thu, Dec 17, 2026 at 03:43:07PM -0500, Mike Snitzer wrote:
>>> nfsd_unlink() looks up the entry to be removed, then collects the
>>> parent directory's pre-operation attributes. When fh_fill_pre_attrs()
>>> fails, the error path unlocks the directory but never drops the
>>> reference that the lookup took on the entry.
>>> 
>>> fh_fill_pre_attrs() fails when getattr on the directory fails, for
>>> instance with -EIO once the underlying filesystem has shut down. Each
>>> REMOVE of an existing name then leaks a reference to that name's
>>> dentry. The leaked reference pins no mount, so the exported
>>> filesystem can still be unmounted, and generic_shutdown_super() then
>>> finds the dentry in use (the last line only with
>>> CONFIG_BUG_ON_DATA_CORRUPTION):
>>> 
>>>   BUG: Dentry ... still in use (1) [unmount of xfs dm-1]
>>>   VFS: Busy inodes after unmount of dm-1 (xfs)
>>>   kernel BUG at fs/super.c:647!
>>> 
>>> Drop the reference before taking the error path.
>>> 
>>> Upstream, commit bd6ede8a06e8 ("VFS/nfsd/cachefiles/ovl: introduce
>>> start_removing() and end_removing()") removed this leak as part of a
>>> larger rework that is not suitable for stable kernels.
>>
>> Why is that rework not ok?
>>
>>> Fixes: a332018a91c4 ("nfsd: handle failure to collect pre/post-op attrs more sanely")
>>> Cc: stable@vger.kernel.org # v6.6+
>>> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
>>> ---
>>> This is a stable-only fix: there is no upstream commit to backport.
>>> Mainline does not have the leak since v6.19, where commit bd6ede8a06e8
>>> ("VFS/nfsd/cachefiles/ovl: introduce start_removing() and
>>> end_removing()") reworked nfsd_unlink() so that its error path ends in
>>> end_removing(), which drops the dentry.  That rework belongs to a VFS
>>> directory-locking series and is not suitable for stable.
>>
>> Again, why not?  How many patches is needed to do that?
>
> This is the start_creating / end_creating series.
>
> For 6.18.y, I'm estimating 8b45b9a88233, 4037d966f034, 7ab96df840e6,
> bd6ede8a06e8, eeec741ee0df, 8c256fba2b46, and 24c975bbdd56.
>
> For 6.12.y and 6.6.y, those plus several groundwork patches, and
> would require significant testing.

Plus I expect these older two kernels would not be clean backports.

-- 
Chuck Lever
