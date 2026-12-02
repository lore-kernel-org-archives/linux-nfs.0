Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221766;
	b=bgPlP/b80L1mbXWXhYNDIXA+4DJoQ12NXSj/IcQuO9s5nqH2J7xwnKHBBKJMNL7B5Tdj
	 J0bVbFEwNKCbKYf8N8LHH0CSC99ig788u1vYlQYrHCiBzJZCPnR7jz9Zi1RAeGJaud2Ba
	 ybvH8Al2d05Rh7WHMvbdEMvZlClxn4cHEUjjsV8P1BYaG26ysHdaxO0eIilJGXNzGQ3CJ
	 u9Q5Cmg/KVOSbU4Dt495S7y05D5G/bQ9kF0Y9cMGIGlU7hMRBLfDCJFP1nyTq+S239uPn
	 os2PUwYolsEkaSIh8VdGXDMv/g47t/IZaAygJ/PifrjhuP/zo+nOswQNkdpNBlGKO7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221766;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=BnXY4zt9+KRAmLZCOtMcTioc8GiWqTrCdZsBA/IwMjc=;
	b=TH0CFLSENxD0BC59/a1EToRCrveEablECZkBppF0MHMQvR+P65rEmhGFY0KYaNIESclX
	 Tr2B5YPMpWoPlhruWiZGy91+xrB2EWyNdWvmsu/PjOO0cBbtwH2c6cQG4pjvBOS75Rsyk
	 DuKD28biCPq12oHSmzNaQ7G9Q80/yh1MBBztRG6ZdLgrjr0eA+QM7VQLH5noQTiyREGsX
	 KfupFsaCwICw7qobA2qtCHOgjMkHyHKqLm+9BGPsV3A4bcUn24xegX0+7Rqb/yDPxy9lc
	 CQpI5f651KYT7C//w2fqbBGJtDvXk92Umk/H9fHIxyxemNMoK58pQPJ+BvsXLJ/0U5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=MWVwgr8g;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31196606A31A;
	Wed,  2 Dec 2026 14:29:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31196606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=MWVwgr8g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=BnXY4zt9+KRAmLZCOtMcTioc8GiWqTrCdZsBA/IwMjc=; b=MWVwgr8gA8tutizGWv6XN8fO/P
	QYAsru27jzG2RoYoS4TGobxS0TqJhJWsvdFCI0UerTl80PoPW1nSAQX3L+QIrOLeh7LdiNA1HmzFn
	bDLV3npIANDiDjWDjbeFxHyIT5ihJSVVmxjHSDfNFICsHOH4+oyEpTf4Inx+UCQWO7f6cClie9LaD
	IVFd5jq+vkkjeiSr7C2GReOh52JMZUQFUF+lq+8EArQ1NfsHgN4tgYEKiUfd0aGEvJ88HXUPJkW9U
	jPbqfoSwq6GSdIMxpPZjyvmZr/2HmZeHzy8VbWeIPciPhjrUxGFG7htc+6QXc5ke3GbdeN85G/jB7
	buREs7c3tgkkDVN5Sua6RE4WF4GC23z5geIQwD1QSY0eZ4xwBLYppc06ADOqb7z7rzABGFUXIiQSg
	9aTe3xi2BkvOX1oGSHQTYcIDGyX+5kWuHidyGd5AcCNAs41zOAbiJy+LUfGpw7DpSTJUCDAVo7S2A
	sB4aa82yZBdsvnEnvCzg6FHp;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYlKi-00000000hht-3YnD;
	Wed, 02 Dec 2026 14:29:20 +0000
Message-ID: <67f8735a-f827-4733-854d-579787012ec3@samba.org>
Date: Wed, 2 Dec 2026 15:29:19 +0100
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
To: Chuck Lever <cel@kernel.org>, Ammar Ratnani <ammrat13@gmail.com>,
 Li Xiasong <lixiasong1@huawei.com>
Cc: Trond Myklebust <trondmy@gmail.com>, Jeff Layton <jlayton@kernel.org>,
 NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>,
 Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>,
 Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>,
 linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, Tim Menninger <tmenninger@everpuredata.com>,
 Leon Romanovsky <leon@kernel.org>, linux-cifs@vger.kernel.org
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
 <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
 <a200a36d-0fe2-48ed-83bf-8d3ff558f7f7@samba.org>
 <426096d5-42e7-4b67-9e85-f4da470d0a4f@app.fastmail.com>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <426096d5-42e7-4b67-9e85-f4da470d0a4f@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 02.12.26 um 15:17 schrieb Chuck Lever:
> 
> 
> On Wed, Dec 2, 2026, at 6:11 AM, Stefan Metzmacher wrote:
>> Am 02.12.26 um 09:16 schrieb Ammar Ratnani:
>>>> Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
>>>> ESTABLISHED? The description of ba88a28b47a7 covers only the
>>>> connected case.
>>>
>>> I can say what was going through my head when I wrote the code in Commit
>>> ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"). I
>>> assumed that anyone calling rdma_disconnect() on a connected RDMA ID
>>> would be prepared for the disconnect to actually happen, and thus would
>>> be prepared to handle an RDMA_CM_EVENT_DISCONNECTED. I thought that
>>> checking that the current state is RDMA_CM_CONNECT would be a sufficient
>>> guard. I did not consider IDs that never reported ESTABLISHED, to answer
>>> your question, Chuck.
>>>
>>> I'd also like to point out that the reason ba88a28b47a7 exists is
>>> because smbdirect_socket_destroy_sync() waited for the event, and would
>>> hang if it never came. I see that the wait was removed in Commit
>>> 4ca76b89917a ("smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED
>>> in smbdirect_socket_destroy_sync()"). Perhaps it would be safe to revert
>>> ba88a28b47a7 altogether? Perhaps that wouldn't be correct though, since
>>> then the event could get dropped.
> 
>> I don't think a revert is right. For an established connection the
>> DREQ and the DREP also fail if the link is down or the address was
>> removed, and without ba88a28b47a7 the ID stays in RDMA_CM_CONNECT and
>> the consumer never gets an event. smbdirect doesn't wait for it anymore
>> since 4ca76b89917a, but other consumers rely on it.
> 
> I disagree: I think a revert now is correct. There is clearly a regression
> in v7.4-rc for RPC/RDMA and it is already late in the -rc window.
> 
> But then ba88a28b47a7 should be resubmitted for the next merge window with
> the RPC/RDMA regression addressed properly, to address Metz's concerns.

That's also fine, then I'll wait for the revert and post v2 of:
https://lore.kernel.org/linux-rdma/cover.1796215022.git.metze@samba.org/
with that patch included again, ok?

metze

