Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164713;
	b=X5NIaFe6tF9dzeZPK85ztL7kddK0uyunQvj3jFe1kFEw9nzghaVPVXj4dlt8fbZsF6x9
	 HEW/b3QQ0cRs9mTpJ8R5GAOkeKuRHStagK8myIIXQicRLa4/N4+Y3HtGD7dSzqRW1qBuL
	 QeQFw57x1K2yfFIyO3Gxotm8Q0DpR8Vx4A9CUNpqPKwQo6fMDp166ldhAx/NZokyFm6JO
	 WE8oB3AGaVajXUjLmZlgVRvEUK2hjemjueaWr94SkYYti1tyWerqT6WcHYO6HkHbDlBVu
	 cNh9Lb4KSylMZxXnAVUIHGyzVO+sAqVSgidrXkUzmj6sQUCkFtaudM2Y+Cd11FWBRsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yts1S/0BnVXEE4BMtWxtjtlmZOow/2xj0u9ypbGkBhQ=;
	b=WJ70Ly1pq5uGW/HvczfwsxWHhDdKALq5UPtnf9fetR/ipoJs5EvcW52i8z5imA30gaMw
	 /XeqMHc/syi1Irx4them7aVZ5i1EfizckgSELjcVE/tAILpqlriwozxXMim4eoSLlFHr0
	 FR5AuTmkiumlVCyG5UCBqZSGFts5JqEXkzSr+MTrCLyWp5FvECkVM9mA0Z+KVxfepXsVb
	 Hy4gSY3/BeylVbGY6SkD6Pi3V/dr6XLv++riAGgH0Vbdf6zysMQLSHdMK4fDJ2ny0sEjS
	 EjO+TV8OYmg0psmF9kr8tIg+TlNOwx3ANcakK2V2R9dEwf3y5dcxPB7wXeNAu5zSiRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+1T6Dgu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2117606A31A
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 22:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2117606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N+1T6Dgu
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b502b9b702so148611617b3.3
        for <linux-nfs@vger.kernel.org>; Tue, 01 Dec 2026 14:38:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164712; cv=none;
        d=google.com; s=arc-20260327;
        b=MfYy6tCkaOPqid5FNoAOdbrrBa0AsF7UThqNZlRRtOK7x6PuxOGmj4TkPBCG3TVIE2
         Ix5tcV07IFoQmuoBVreIwRmKty6LuYL3RYHccJKTaqFDDk2qu8mmFZZ/MO2dS87qDcMq
         HbaZlWExu+Na25GUuLHKsjq7WGa5xjFpdORRD90n8v4FUsasOlJOw+89biX2m4/2mvVh
         rka53o3TpemsWDmp7tPfOUx0xYt2N4Ms1NAlxkntwkBEAG/04jHGqwzeURwbg3yivGId
         HN5KKsJ4B3ElsHh4KQJmWqa2maPrPPOA2zzcEVzjWEy3i0V2hlljOiBhYTlFTVG5em5A
         5CUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yts1S/0BnVXEE4BMtWxtjtlmZOow/2xj0u9ypbGkBhQ=;
        fh=q4Roc4PuFnd3fis3AL2MDPX2+m6Z2IoAaLhCx/vApy4=;
        b=RyR+ODEuFSW/Cpo+z4TlFq22d+GFJ/hOYAv+97JuRQ8zE4qRLwwQ1gaAFk9AQdhTng
         8SeXbAsfMGaAUfNCTpfXBURl/HNypOiaHIcNLd487WZ2phIr62UUl88UZCm3Js6Iuxe8
         9Tx94U5Gh8z/TcpVwo5geUZvNLf5eMLW+EyC8Iaz5vSNWYF4tkWpzlhpbrf1EdRmWDxN
         o/Cj+nuowXRkZkUzPLwBNiYStuafQFym6CyT0bAbPfc/CJQb4qZU20C+adJ7R+QZFgk+
         oDM5VXlCYWk5aK3i9fdZEW7LrR1RhOSk5Jlczi9pdLfcHg1f0fVIBeK9tlzgZ31cPteX
         MCEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164712; x=1796769512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yts1S/0BnVXEE4BMtWxtjtlmZOow/2xj0u9ypbGkBhQ=;
        b=N+1T6DgutCrl+FH+zTKWn0QKxmv7+bwujEer88o9XlHqmXut6PJhYOJ0F7vnQJtIbx
         jejUnR5xATfm6J0cp3av8Gcrd9++gLrg+B0AczZtizz8csT9kna5E698i5NIzhzYXqcx
         vfFaXQxYXF4zv688lotr5uswxAV9eFGOEYJfl9NN2f6EXMBWJs66rn1XJA91c1xLfs7m
         88Q7spzim5wT8C2yq8ASX62EgoDHO8BSSVQMGtgI/yA7u4kMaRlXgKaoLohlqzOaCrrX
         BVOKeuWwZv1KCvUeKNRmZtWfItCkrHX6ELnzzdiVhdkICkXWHWq1sdpwHlmmqr2xnAch
         Pofw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164712; x=1796769512;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yts1S/0BnVXEE4BMtWxtjtlmZOow/2xj0u9ypbGkBhQ=;
        b=hzMrapVLWB/bJTOkexMfe9tr2F6ukdGuPb9iIZIgYT49PekX2ttBeiXp4QVqunqnqy
         g0mEqpaEtSVYWDPLvU3PahF5Sha5D5vOFFsRZKYgwJdWVy2fl+zeDZ25MazKS4Rf0RBK
         CEUN/V7fvCg0OyGVXukQzIh7LThmF+LH5LOLG8oTBPrpwTWe3+9o6TTXsJJ3U7BqwWW8
         tSE2gpWcu6M1RlkWoGoVK3ZTlBKK6u6AOZQnLvCANZ7mxbHoRZ/NKeW2P8L6VHvENzo8
         gyQuCqRBb/r3cO996u8krYuPjmylCr96vf4bo7mioW6+beyuW+6q/vhnI5FBPpg6vpN4
         XMew==
X-Forwarded-Encrypted: i=1; AL+hErEEuYTM/C9OgL60IytraQYkUkePp5UyTk88DjFMDS0FX6Eksi+wohwGxJZGuAsKf4i0I4YzDMMJKto=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Xf7YsZI5Ze1iycTbYAr4IFGTiZXnBovKusHQKk1Z8s3+uJvAh
	Kt4BbThAdUJyQGhtdiHFJiIbcHYfLhSqnm1M6ICkFM3oIBUXt2rWGRwAy1iCriAkqLpLlpP1AFx
	u0fxO7oSxktXTKWT1xXozreL4Swpvyhm1JUSQ
X-Gm-Gg: AZFdTZfUXy1n0yvmZ/ms6+pu+zNRQHrW6D06fvqbNkMhJMDcWTC6pW3SqhqQFei78Zt
	5zvXCMuA9ud6pRzDoGTgmQa+XFJd9bZsf9p2uxR+9x4BaEJstdAntE9PnLVfe0jahpGS7YTMquX
	awQe6cScUW1sBxvTv2KvwmFL78trrBpniRaXIMmDLX/QvjgpK4H2yHLOIoP4MRC/VJuaelRFFlE
	3bVzHg7TaLjz0hcu1DHllwOxaFPzmIZL8B6/JIIRY6/zd5GTIY5vwPt/WXAzbW/Koq2ozhZtrVq
	hoWFg0GmPIH15wI0ieh3w+unnmnaajik9XUzWutfJRGNT4duI3Q4lVDF1zVCxv3+hmSUrumRn8Q
	EYmmEcygoehNiH/4FL6Md18mxylGSrvWtcQbGBQHuvIzaQxgk0fG+bEOT
X-Received: by 2002:a53:ac8f:0:b0:67d:bf69:c3ee with SMTP id
 956f58d0204a3-67df42cf88dmr13705370d50.11.1796164711566; Tue, 01 Dec 2026
 14:38:31 -0800 (PST)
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
In-Reply-To: <e3e8abb9-caa1-432a-ad3f-335106fce817@app.fastmail.com>
From: Rida Shamasneh <ridahani@gmail.com>
Date: Wed, 2 Dec 2026 00:38:02 +0200
X-Gm-Features: Aa3M54oCYASG_0Z21Ce4gTCBnretxDglHNReJo_F9R3Vv0e9EdxdEFg7ZJ3hgKY
Message-ID: <CANkg2rMdsNvRnccvEQLAcMw6udvLOggpumNWXdL4MSRKwn4xTQ@mail.gmail.com>
Subject: Re: RFC: RPC-over-RDMA client transport for pynfs (testserver.py --rdma)
To: Chuck Lever <cel@kernel.org>
Cc: Calum Mackay <calum.mackay@cdmnet.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the update, and thanks to Calum for the sign-off.

My plan has two steps:

1. First, a patch series for the happy path: the RPC-over-RDMA client
transport (RFC 8166) with its tests and README documentation. It needs
only librdmacm and libibverbs, loaded on first use, so TCP users are
unaffected.
2. Then, a follow-up series that makes the RDMA parameters
configurable and adds hooks for custom and negative tests (malformed
chunk lists, odd credits, inline-size boundaries). That is the
scaffolding for your svcrdma work.

On testing: I developed and tested it with soft-RoCE (rxe) and with
SoftiWARP (siw) against the Linux kernel NFS server over RDMA. I have
not been able to try it on real RDMA NICs, and I'd welcome anyone with
that hardware running it, since NIC behavior can differ from
soft-RoCE.

If you have particular svcrdma corner cases in mind, tell me and I'll
design the hooks around them. Please let me know when the release is
out and which branch you'd like the patches against.


On Tue, Dec 1, 2026 at 4:49=E2=80=AFPM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Tue, Nov 24, 2026, at 10:43 AM, Chuck Lever wrote:
> > [ Corrected Calum's email address ]
> >
> > On Mon, Nov 23, 2026, at 4:08 PM, Rida Shamasneh wrote:
> >> Hi Calum,
> >>
> >> (Resending in plain text: my first copy was rejected by the list for
> >> having an HTML part.)
> >>
> >> I've added an RPC-over-RDMA (RFC 8166) client transport to pynfs, so t=
he
> >> NFSv4.1/4.2 tests can be run against a server over RDMA:
> >>
> >>     ./testserver.py --rdma SERVER[:PORT]/PATH <tests>
> >>
> >> Before I clean it up for submission, I'd like to know whether you woul=
d
> >> be interested in having this upstream, and how you would like it split=
.
> >>
> >> WHY
> >> pynfs can only exercise a server over TCP today, so the RDMA transport
> >> code of a server (svcrdma in nfsd, for one) gets none of the
> >> protocol-level coverage the tests give it over TCP. This runs the same
> >> tests over RDMA, including chunks, the backchannel (RFC 8167) and the
> >> connection setup (RFC 8797).
> >>
> >> WHERE
> >> https://github.com/RidaShamasneh/pynfs/tree/add_rdma
> >> 17 commits on top of master, about 3,000 lines added: ~1,200 for the
> >> transport (rpc/rdma.py, rpc/rdma_verbs.py), ~1,350 of unit tests
> >> (nfs4.1/rdmatests), ~150 of README (nfs4.1/README, "RPC over RDMA"),
> >> and the rest glue in nfs4client.py, nfs4lib.py, rpc.py, testserver.py
> >> and environment.py.
> >>
> >> WHAT IT DOES
> >> - Pure Python and no new dependency: it talks to librdmacm and
> >>   libibverbs through ctypes, loaded when the first RDMA connection is
> >>   made. TCP behaviour is unchanged (apart from the logging fix below).
> >> - The inline size is negotiated with the RFC 8797 private data (4 KB
> >>   with nfsd, 1 KB otherwise).
> >> - Read, Write and Reply chunks. The Reply chunk is sized per call from
> >>   the session's maximum response size and a bound on the COMPOUND's
> >>   reply. READ data goes in a Write chunk. The data of a big WRITE is
> >>   sent from the caller's own memory with a Read chunk at its position,
> >>   so nothing of it is copied in Python.
> >> - The backchannel works over the same connection, with separate forwar=
d
> >>   and backward credits.
> >> - A lost connection fails the waiting calls at once, instead of leavin=
g
> >>   them to pynfs's 300 s timeout.
> >>
> >> TESTING
> >> Against a Linux nfsd 5.15 over soft-RoCE (rxe), the pass/fail results
> >> over RDMA are identical to TCP, test for test, as NFSv4.2 sessions
> >> (testserver.py's default minorversion) and, for the 179-test subset, a=
s
> >> NFSv4.1 sessions too. That subset is what I used as a regression
> >> (exchange_id, create_session, sequence, open, rename, file, dir and
> >> others). The remaining groups (copy, xattr, deleg, pnfs, flex and
> >> others) and courteous/callback were run as NFSv4.2 and also match TCP.
> >> The failures are ones nfsd also has over TCP. The reboot group has not
> >> been run over RDMA. The transport has 80 unit tests of its own (from
> >> nfs4.1: python3 -m unittest discover -s rdmatests -t .); about half of
> >> them need no server.
> >>
> >> NOT COVERED / LIMITATIONS
> >> - Only tried against nfsd 5.15 over soft-RoCE: no iWARP, real hardware=
,
> >>   other servers or RPCSEC_GSS.
> >> - Client side only, and NFSv4.1/4.2 only (nfs4.0, nfs3client, the prox=
y
> >>   and the data server are not wired).
> >> - No reconnect: a lost connection stays lost.
> >> - Some of it is nfsd-specific (5.15 wants the Reply chunk to cover the
> >>   whole reply even with a Write chunk, and mishandles a Write list wit=
h
> >>   more than one chunk). It is documented in the README.
> >
> > Fwiw, I'm interested in seeing pynfs get RDMA capabilities. Or, as the
> > kids say these days: +1
>
> I've spoken with Calum about this privately, and he has signed off on
> moving RPC/RDMA forward if we can. We still have a backlog of a few
> previously-posted patches which need to be put into a fresh pynfs
> release first.
>
> I'm working on improvements to svcrdma (the kernel SunRPC implementation
> of RPC/RDMA). It will be great to have scaffolding to build corner case
> testing onto.
>
>
> --
> Chuck Lever



--
--
Thanks,
Rida Shamasneh
