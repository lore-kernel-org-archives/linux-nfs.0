Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796510598;
	b=KYhspuW62WdltD9qP3rDTdkT4h/eNasBp/t9haRt7z4b3Oe8bUdSluGStSZMafTdKb/x
	 7lGWqvhncNFmPJX9sKTBi++501e5r3Qr/n8popYogG3BHP8gZVofEpZrMbQ2aR0Q3NvL2
	 vdAXvjXXA6aTjlRYQjbZafaL8trSTCmHd32iPbd/C40mNRfjCSCr+GOzut23zAZnL9NcM
	 cevidSm0JCctJaFQzMi8QWD+oaLRPWh3WvFECHDugCFOHFOM8UqxDM9RuTywC5vG7hYrh
	 HMeK4ydDVJDE06pf3ZBFOLH4udGrZnt0dUI9T2x4lke23k9yKcZRbNGUAzHNm2sTFHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796510598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kZqAAFh3EKDtuNhD9/DU6Asvgb1n3WRBfYxRS7DMarE=;
	b=AeLP2mNjoKyMkCkuMGkoeqhs6SPnfxsrkwbAx71klaRZiK8TTobpzes33tM2sOM6TZ4E
	 F0WMGFUddqN8Am/7mdN6wnUSNSasqOJ/5IiWKZEysp3l+XBSrmhhO84ltc6yPu916YPtv
	 MMf9c5Lli7mfQJ3JMQES14C380R2I6wbB5gE/bIGPC7DMxcf3nULd2hHbC0bCFp3/MY7T
	 l8kvu5FUEYhUZgjLtLUt5leKdG4sMMRPajcJjY0UneedHywmy0N27zBmaOQgfeQltIsWZ
	 II+2pZRceAcIM7vQWkTqcbF8fHnUVT7ktFBXKAuEt9tpfpOXN6ijxcKa2rm4OrTverA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeMjUSdu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635C0606A31F
	for <linux-nfs@vger.kernel.org>; Sat,  5 Dec 2026 22:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QeMjUSdu
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db763cec7so1765527d50.1
        for <linux-nfs@vger.kernel.org>; Sat, 05 Dec 2026 14:43:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796510597; cv=none;
        d=google.com; s=arc-20260327;
        b=pgt8OxYP8ArQpAKQ7xQUeEsG/Lvy8B+9MJyEgsI3QmRWsn7xwOIzCx9E7uKgRHsaYP
         irfJefumO9SjUHRMNEoMIXLuK0AJAq8MCv2xJ+dIglLcr6WE+0YLWVCnptgtOgLQYgwu
         ZInCX292qVopO+s8p9Gw4hCVKT3oHUpHiIPcxyBYfyVsUilkvtPFRIm+f3dSeRlXikf0
         Entraq0VAWMyWfUG/d8QQSsyiRDnmjpCYN8jkP3QSXtWINd/MC8GliMmgQ+NqhQZBjTM
         4hj1zytmRauAwXc8PYx1b7HPDbpXkwgNjU787NDvxhCIrMLRrl9NRQqpmda9jbKk+mHT
         t3jg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kZqAAFh3EKDtuNhD9/DU6Asvgb1n3WRBfYxRS7DMarE=;
        fh=qNUhecCs6tKfeTxCVV/Nnho1l8VxtS5fiAQVyUbsrVY=;
        b=iN+y5IFMK7VGI9vbdrPNT2ZJ2KgLjlt69LeZRKE2vFDxzYnWMVf+5m7ZR++gdgFuoQ
         6JhRnv3r77PSysQ0R6sqCHGDd7Gt3s8od7YZJeYb3QGZ72+x6Kf9P+P0/0Gu1Uy6lGIE
         NYScZaplkL6GGbMP8MvFSa65PRcugWDOmTTkmK54ehu8oSA928srMEUY1BRe6ib1E4tO
         9mOl19MAJDz9HGqVbSh4mWPMOPwuiOV+VIJSS09p8vVa+td4UkISa68mVvl+STrd66Vc
         C0R7KiFnfr7TGeLlbBI/oB6wO6peo3KTDJFb1WgvePSr7FGqswtlK7mh/iVkVFSebvMf
         m0nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796510597; x=1797115397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZqAAFh3EKDtuNhD9/DU6Asvgb1n3WRBfYxRS7DMarE=;
        b=QeMjUSduKVc5JtnFiAzXT70r+46mzNhBFdy/tLFCLLfBxPeUuX1sIwixFMQ+W9+WLe
         S4xRqCby72srgYYra+iqL6slUiP6vIBMHmoyy+be9wAgDCQ6SuOG5OjZLOtr+0q/+Tvm
         H0Mz3B9F+3D0K76oZfkVMGTukfy8h0b5fmLDS8IjVi99PftN/n+E6Owk9VSTujh3RH4u
         C39ccNL3vqbtvcO0ohQVqGFvBrEmjyd3YgRqJzWew6XmNQYFTrs2ALqabavPreNzu68I
         vSIFaeSnGbf5bAxtOedqSSQrOgKeMtGv4VdHsFdZrbyFU8JjSibvr+xAGiZeBVWPQKLg
         J4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796510597; x=1797115397;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZqAAFh3EKDtuNhD9/DU6Asvgb1n3WRBfYxRS7DMarE=;
        b=ptux2N/NSLxUaJWSl49tXui0KbUfKLWw7SmJc0JGubqa49NYBmbE5u+g79M2eVSWxt
         mMxJ/LmMQIGsiFqwDKZMXvSE4NuX5f4rtS8hL/Jk60Ybql/f1QKDdxB8PnptzSpm+eej
         41cgeQl6RPHpMDLkKxowk3BS7WvVDLbDBMPLdiECCUIApo4SL1rcn9IUKejfbm/pLsNi
         qDRH8MQyrvjsh7Io9odJeWf2TjzLVbntyn0GHZ0zPWwapg5BnCI5VCl2/IsKVNZu/I5I
         O3ieN21a3vyCRyChiyiLCzXcsnSSW7T7LL+SZOohS4tyKLPxZDQW0+l8QLCSeqhMnG7D
         TYLg==
X-Forwarded-Encrypted: i=1; AL+hErE2BDXlg5Q85D573QlPMeA/l267Sye6guhYHxmUPDwVoxiqupf7od7lHBO5rpkBI8suhthcvKItFH4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfTdb49ESQrpzReeWuEMECt8j12KhHZpY5Wkpsk7niMbGenQqG
	zPuT7szZ8Th5alpR+xOrv0pQBbhSkTRwKGyQkxO4L/uwkoMgM7heGSOzTqutitwAH8W/7Y+QMXp
	e3TAtv5iKp/vM0kCZqZGCA7q2OFn8UNM=
X-Gm-Gg: AZFdTZfRr0rXH+vwUaCeLNtvUkIgqBxa4Y8Ic99qlbHLrBfJ/hkt+QveQKakScF+fc0
	THJKbe7eAEukEY/CXHy78gFcLBQ0aEpO2sbQAGKxN5P1+TPU0NyiwzWgGbp9HWIViVX5hIplxdP
	r5Cg7Me6tQiTGInib1pO84HJu/yNsn6gcWQg5Sdn1kNlfrlKphcUzlaR1ZB0IqfU1nwCX0sPDty
	tjobv9orxZ+BwBBWNiJsBBUVe4CT0084B5Ls8agpKekk0Wq9PbbP+NwbgorC7cQ3VOCr5tEielI
	PD8QSBD/nZqcWPmpzCepFtXEOdCaPsmOhdDO4R2ifg/CQFLLids4tUVlOUEVkfaVLW71ftsbST6
	cedvrcB5Ibvmxyh6f5feM+0jL7BCkWmfMpYTMJVJ8MWdiuqg6b+cZ45sSV9YCBypVfx8=
X-Received: by 2002:a05:690e:4012:b0:67d:d7ee:e25b with SMTP id
 956f58d0204a3-67f724820c6mr2358057d50.79.1796510597287; Sat, 05 Dec 2026
 14:43:17 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CANkg2rNRVyYLYLaVnCz75nYvC0DAKrphNazX1Asacf8MuBnxAg@mail.gmail.com>
 <525d6d4a-f015-415a-a4b9-9ffdbb8966be@app.fastmail.com> <e3e8abb9-caa1-432a-ad3f-335106fce817@app.fastmail.com>
 <CANkg2rMdsNvRnccvEQLAcMw6udvLOggpumNWXdL4MSRKwn4xTQ@mail.gmail.com> <CANkg2rO8NOJmUph8AGc81_HhY8p=awDm=9iNPbJ8f_AfuDsj1A@mail.gmail.com>
In-Reply-To: <CANkg2rO8NOJmUph8AGc81_HhY8p=awDm=9iNPbJ8f_AfuDsj1A@mail.gmail.com>
From: Rida Shamasneh <ridahani@gmail.com>
Date: Sun, 6 Dec 2026 00:43:01 +0200
X-Gm-Features: Aa3M54phUx3cll2xsTef3QIXLU8Dt3j1lzhu2c120XJeIdXc_4aFnzc7DMCbuTc
Message-ID: <CANkg2rOxaRAr+mfH3hP79pj-0NrGDkbZEf7B=CaXc12qvi+7Ag@mail.gmail.com>
Subject: Re: RFC: RPC-over-RDMA client transport for pynfs (testserver.py --rdma)
To: Chuck Lever <cel@kernel.org>
Cc: Calum Mackay <calum.mackay@cdmnet.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chuck,

A short update on the RDMA work for pynfs:

You can get a quick overview from the following PR:
https://github.com/RidaShamasneh/pynfs/pull/1

WHERE IT STANDS
I plan to share it as a series of 6 patches:
 1. rpc: add an RPC-over-RDMA client transport
    (rpc/rdma.py and rpc/rdma_verbs.py)
 2. rpc: pass transport hints through send_call and add connect_rdma
 3. nfs4.1: add --rdma to testserver.py to run the tests over RDMA
 4. nfs4.1: add unit tests of the RDMA transport
 5. nfs4.1: add server tests for NFS over RDMA
 6. nfs4.1: document running the tests over RDMA

Over TCP nothing changes. RDMA is only used with --rdma, and the
librdmacm and libibverbs libraries are loaded through ctypes when the
first RDMA connection is made, so there is no new Python dependency.

TESTING
Against Linux nfsd 5.15 over soft-RoCE and soft-iWARP, and also against
NFS-GaneshaV15.13 (source with RDMA support) the testserver.py --rdma
run with --minorversion=3D1 or --minorversion=3D2

LIMITATIONS
Client side only, NFSv4.1/4.2 only, no reconnect, and tested only
against nfsd over soft-RoCE/iWARP (No real hardware or RPCSEC_GSS).
Some behaviour is nfsd-specific and described in nfs4.1/README.
I also have a branch that adds --rdma to the NFSv4.0 tests; I would
send that after this series.

When do you think I should submit this patch series?

Thanks,
Rida Shamasneh


On Sun, Dec 6, 2026 at 12:41=E2=80=AFAM Rida Shamasneh <ridahani@gmail.com>=
 wrote:
>
> Hi Chuck,
>
> A short update on the RDMA work for pynfs:
>
> You can get a quick overview from the following PR: https://github.com/Ri=
daShamasneh/pynfs/pull/1
>
> WHERE IT STANDS
> I plan to share it as a series of 6 patches:
>  1. rpc: add an RPC-over-RDMA client transport
>     (rpc/rdma.py and rpc/rdma_verbs.py)
>  2. rpc: pass transport hints through send_call and add connect_rdma
>  3. nfs4.1: add --rdma to testserver.py to run the tests over RDMA
>  4. nfs4.1: add unit tests of the RDMA transport
>  5. nfs4.1: add server tests for NFS over RDMA
>  6. nfs4.1: document running the tests over RDMA
>
> Over TCP nothing changes. RDMA is only used with --rdma, and the
> librdmacm and libibverbs libraries are loaded through ctypes when the
> first RDMA connection is made, so there is no new Python dependency.
>
> TESTING
> Against Linux nfsd 5.15 over soft-RoCE and soft-iWARP, and also against
> NFS-GaneshaV15.13 (source with RDMA support) the testserver.py --rdma
> run with --minorversion=3D1 or --minorversion=3D2
>
> LIMITATIONS
> Client side only, NFSv4.1/4.2 only, no reconnect, and tested only
> against nfsd over soft-RoCE/iWARP (No real hardware or RPCSEC_GSS).
> Some behaviour is nfsd-specific and described in nfs4.1/README.
> I also have a branch that adds --rdma to the NFSv4.0 tests; I would send =
that after this series.
>
> When do you think I should submit this patch series?
>
> Thanks,
> Rida Shamasneh
>
> On Wed, Dec 2, 2026 at 12:38=E2=80=AFAM Rida Shamasneh <ridahani@gmail.co=
m> wrote:
>>
>> Thanks for the update, and thanks to Calum for the sign-off.
>>
>> My plan has two steps:
>>
>> 1. First, a patch series for the happy path: the RPC-over-RDMA client
>> transport (RFC 8166) with its tests and README documentation. It needs
>> only librdmacm and libibverbs, loaded on first use, so TCP users are
>> unaffected.
>> 2. Then, a follow-up series that makes the RDMA parameters
>> configurable and adds hooks for custom and negative tests (malformed
>> chunk lists, odd credits, inline-size boundaries). That is the
>> scaffolding for your svcrdma work.
>>
>> On testing: I developed and tested it with soft-RoCE (rxe) and with
>> SoftiWARP (siw) against the Linux kernel NFS server over RDMA. I have
>> not been able to try it on real RDMA NICs, and I'd welcome anyone with
>> that hardware running it, since NIC behavior can differ from
>> soft-RoCE.
>>
>> If you have particular svcrdma corner cases in mind, tell me and I'll
>> design the hooks around them. Please let me know when the release is
>> out and which branch you'd like the patches against.
>>
>>
>> On Tue, Dec 1, 2026 at 4:49=E2=80=AFPM Chuck Lever <cel@kernel.org> wrot=
e:
>> >
>> >
>> >
>> > On Tue, Nov 24, 2026, at 10:43 AM, Chuck Lever wrote:
>> > > [ Corrected Calum's email address ]
>> > >
>> > > On Mon, Nov 23, 2026, at 4:08 PM, Rida Shamasneh wrote:
>> > >> Hi Calum,
>> > >>
>> > >> (Resending in plain text: my first copy was rejected by the list fo=
r
>> > >> having an HTML part.)
>> > >>
>> > >> I've added an RPC-over-RDMA (RFC 8166) client transport to pynfs, s=
o the
>> > >> NFSv4.1/4.2 tests can be run against a server over RDMA:
>> > >>
>> > >>     ./testserver.py --rdma SERVER[:PORT]/PATH <tests>
>> > >>
>> > >> Before I clean it up for submission, I'd like to know whether you w=
ould
>> > >> be interested in having this upstream, and how you would like it sp=
lit.
>> > >>
>> > >> WHY
>> > >> pynfs can only exercise a server over TCP today, so the RDMA transp=
ort
>> > >> code of a server (svcrdma in nfsd, for one) gets none of the
>> > >> protocol-level coverage the tests give it over TCP. This runs the s=
ame
>> > >> tests over RDMA, including chunks, the backchannel (RFC 8167) and t=
he
>> > >> connection setup (RFC 8797).
>> > >>
>> > >> WHERE
>> > >> https://github.com/RidaShamasneh/pynfs/tree/add_rdma
>> > >> 17 commits on top of master, about 3,000 lines added: ~1,200 for th=
e
>> > >> transport (rpc/rdma.py, rpc/rdma_verbs.py), ~1,350 of unit tests
>> > >> (nfs4.1/rdmatests), ~150 of README (nfs4.1/README, "RPC over RDMA")=
,
>> > >> and the rest glue in nfs4client.py, nfs4lib.py, rpc.py, testserver.=
py
>> > >> and environment.py.
>> > >>
>> > >> WHAT IT DOES
>> > >> - Pure Python and no new dependency: it talks to librdmacm and
>> > >>   libibverbs through ctypes, loaded when the first RDMA connection =
is
>> > >>   made. TCP behaviour is unchanged (apart from the logging fix belo=
w).
>> > >> - The inline size is negotiated with the RFC 8797 private data (4 K=
B
>> > >>   with nfsd, 1 KB otherwise).
>> > >> - Read, Write and Reply chunks. The Reply chunk is sized per call f=
rom
>> > >>   the session's maximum response size and a bound on the COMPOUND's
>> > >>   reply. READ data goes in a Write chunk. The data of a big WRITE i=
s
>> > >>   sent from the caller's own memory with a Read chunk at its positi=
on,
>> > >>   so nothing of it is copied in Python.
>> > >> - The backchannel works over the same connection, with separate for=
ward
>> > >>   and backward credits.
>> > >> - A lost connection fails the waiting calls at once, instead of lea=
ving
>> > >>   them to pynfs's 300 s timeout.
>> > >>
>> > >> TESTING
>> > >> Against a Linux nfsd 5.15 over soft-RoCE (rxe), the pass/fail resul=
ts
>> > >> over RDMA are identical to TCP, test for test, as NFSv4.2 sessions
>> > >> (testserver.py's default minorversion) and, for the 179-test subset=
, as
>> > >> NFSv4.1 sessions too. That subset is what I used as a regression
>> > >> (exchange_id, create_session, sequence, open, rename, file, dir and
>> > >> others). The remaining groups (copy, xattr, deleg, pnfs, flex and
>> > >> others) and courteous/callback were run as NFSv4.2 and also match T=
CP.
>> > >> The failures are ones nfsd also has over TCP. The reboot group has =
not
>> > >> been run over RDMA. The transport has 80 unit tests of its own (fro=
m
>> > >> nfs4.1: python3 -m unittest discover -s rdmatests -t .); about half=
 of
>> > >> them need no server.
>> > >>
>> > >> NOT COVERED / LIMITATIONS
>> > >> - Only tried against nfsd 5.15 over soft-RoCE: no iWARP, real hardw=
are,
>> > >>   other servers or RPCSEC_GSS.
>> > >> - Client side only, and NFSv4.1/4.2 only (nfs4.0, nfs3client, the p=
roxy
>> > >>   and the data server are not wired).
>> > >> - No reconnect: a lost connection stays lost.
>> > >> - Some of it is nfsd-specific (5.15 wants the Reply chunk to cover =
the
>> > >>   whole reply even with a Write chunk, and mishandles a Write list =
with
>> > >>   more than one chunk). It is documented in the README.
>> > >
>> > > Fwiw, I'm interested in seeing pynfs get RDMA capabilities. Or, as t=
he
>> > > kids say these days: +1
>> >
>> > I've spoken with Calum about this privately, and he has signed off on
>> > moving RPC/RDMA forward if we can. We still have a backlog of a few
>> > previously-posted patches which need to be put into a fresh pynfs
>> > release first.
>> >
>> > I'm working on improvements to svcrdma (the kernel SunRPC implementati=
on
>> > of RPC/RDMA). It will be great to have scaffolding to build corner cas=
e
>> > testing onto.
>> >
>> >
>> > --
>> > Chuck Lever
>>
>>
>>
>> --
>> --
>> Thanks,
>> Rida Shamasneh
>
>
>
> --
> --
> Thanks,
> Rida Shamasneh



--=20
--=20
Thanks,
Rida Shamasneh
