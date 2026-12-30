Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629459;
	b=0u5GlirGzkR3oJ/wqfuvoEqY3MDJ+cpLDNTWmhnNXnAUsdTQBNrE+Vh1n90nq3ZyQNyd
	 zxC1iBPqQtYkiFaB38m+gsMCyj1vzjp2iYxvsqt3+8GSYUMfbzrR5RPfaPdVN+mc9KNkA
	 giKqiiRQd5iNTS/RyjEwvaUS7eQMd16opuxFl+8B+0YU+XZr0gu90iRx6rGihTq0XP5r7
	 osKxNGENCswdBAu2Q1/LI7BXMDcOQZuYYxEEY2TduEGJOXuaa4XOsaGqyXmEzucUJ1Noc
	 tnR7doNEz6sYVP2jMEsGJTVZXeDfq0fObSypQB/gX6tJTKes59Kd5a+eMPMEcMTOY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629459;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=6ZV0vfcnWJb63pmJxGsCcWBoVup8wOi7IA0eh+Qlhso=;
	b=hG9YhAIgduxWdg9UgA/98YzWkNRhNk+eIfYOBIHisiLkzUzl0zwHGOUZdRWkszRbQBoC
	 MC1ZGVuPvLa4fYwFWAkpCJnznH/zOgtq+E2KQpkYJr+E07LuFi3mbTkRwpVQ8HeX8vt9F
	 3CQHN3HQyIFkt3bblndoYIHdJr3bB1nDe4Hn++X3QiMMZ2p/BiouJwPI8z3Tc3difOrZT
	 L2rqpsJCrFJTAymLFeeNf8hPd10z1CsO0NvpG9cJnRKpCZXFkpkR21hqPGRHfwIIdzhEt
	 wP1Ovadte8sCUpnIrhWFI0Tgw3xEyRXrclI77LLpVl9dhlqhxdp4Ll6cT/Z1GAHCJ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ApbRNM/f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD9B606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 11:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ApbRNM/f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C631F000D9;
	Wed, 30 Dec 2026 11:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798629458;
	bh=6ZV0vfcnWJb63pmJxGsCcWBoVup8wOi7IA0eh+Qlhso=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ApbRNM/fAMlisD45sunGL/plpsyARunkq9OI8CyjlVkrmKquRnwMewjUPMeify+c+
	 B1c1mK7Tg7Wka6hLGX4hn0jonLZhpNPXi8H/inMwwThWcknNC4VCu0XeQx38p02jxj
	 6V3v9UMRCNNXSUjn1eZ8I8tEalr0OGcIxrlf9cdL/5ANyzRjJv0AX2LiPcHapmT7sn
	 e+D0A1MD42RMv5AErj67kgU91ze6Gn7uzD/ovAcHM2iOXxBemZMowZvmG33abs/raJ
	 pXXzGxQxAI2Rv8okdyUbsnbqN/Mfp3+PsZXJlA2vGCvDPVTY2ebFDhsZA3HQcf0kkS
	 xJcyvQzr5wk6Q==
Date: Wed, 30 Dec 2026 19:17:33 +0800
From: Zorro Lang <zlang@kernel.org>
To: Cedric Blancher <cedric.blancher@gmail.com>
Cc: Zorro Lang <zorro.lang@gmail.com>, calum.mackay@cdmnet.org, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
	Linux NFS Mailing List <linux-nfs@vger.kernel.org>
Subject: Re: Linux NFSv4.1 client, only one backchannel? Re: [pynfs RFC
 PATCH] server41tests: test CREATE_SESSION forechannel slot minimums
Message-ID: <azTnbrx0bxea3Mqv@zlang-mailbox>
Mail-Followup-To: Cedric Blancher <cedric.blancher@gmail.com>, 
	Zorro Lang <zorro.lang@gmail.com>, calum.mackay@cdmnet.org, Jeff Layton <jlayton@kernel.org>, 
	Chuck Lever <cel@kernel.org>, Linux NFS Mailing List <linux-nfs@vger.kernel.org>
References: <20261228143238.2810738-1-zlang@kernel.org>
 <CALXu0UfH+OxT4JtxGMJLNNRMGeVNcb_svcosmpRUdz8dY8MkSg@mail.gmail.com>
 <CADVQ27q1sderwa8pqb2_u6C8DPeSq=aw4rBKSFNzL+Ug97hf-w@mail.gmail.com>
 <CALXu0Udh9XvX2=hA0dnZMAeGVLt7LyegdRmdeDfgZpjS=5GC+g@mail.gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALXu0Udh9XvX2=hA0dnZMAeGVLt7LyegdRmdeDfgZpjS=5GC+g@mail.gmail.com>

On Wed, Dec 30, 2026 at 09:02:00AM +0100, Cedric Blancher wrote:
> On Tue, 29 Dec 2026 at 19:38, Zorro Lang <zorro.lang@gmail.com> wrote:
> >
> > On Tue, Dec 29, 2026 at 6:47 PM Cedric Blancher
> > <cedric.blancher@gmail.com> wrote:
> > >
> > > On Mon, 28 Dec 2026 at 15:32, Zorro Lang <zlang@kernel.org> wrote:
> > > >
> > > > Add min_slots-gated tests for servers enforcing a minimum forechannel
> > > > slot count, plus a backchannel case in the create_session all group.
> > > >
> > > > Per RFC 8881 Section 18.36.3 a server may change the forechannel
> > > > ca_maxrequests value in either direction, so a server enforcing a
> > > > minimum raises a request for zero or one slot to at least two instead
> > > > of rejecting it:
> > > >
> > > >  * CSESS30 (zero slots): NFS4_OK with ca_maxrequests >= 2
> > > >    (min_slots flag).
> > > >  * CSESS31 (one slot): NFS4_OK with ca_maxrequests >= 2
> > > >    (min_slots flag).
> > > >  * CSESS32 (two slots): NFS4_OK with ca_maxrequests == 2, guarding
> > > >    against a server that ignores ca_maxrequests entirely
> > > >    (min_slots flag).
> > > >  * CSESS33 (one backchannel slot): NFS4_OK with
> > > >    CREATE_SESSION4_FLAG_CONN_BACK_CHAN set and a backchannel
> > > >    ca_maxrequests == 1 (create_session all flag); Linux clients
> > > >    request one backchannel slot by default, so a server must not
> > > >    over-restrict the backchannel.
> > >
> > > Why do Linux clients only request one backchannel? I thought the Linux
> > > client supports more than one backchannel?
> >
> > Hi Ced,
> >
> > Sorry if my wording was ambiguous, I meant one backchannel *slot*
> > (ca_maxrequests == 1 on the session's backchannel), not a single
> > backchannel.
> 
> Thanks for clarifying it.
> 
> However this leads to the question:
> Does the Linux client not support multiple backchannel slots? Or is
> only the Linux server capable of supporting multiple backchannel
> slots?

Hi Ced,

Good catch, I just double checked the kernel code and my commit message
was inaccurate.

Both the Linux client and server support multiple backchannel slots.
On the client, CREATE_SESSION uses the max_session_cb_slots module
parameter (default NFS4_DEF_CB_SLOT_TABLE_SIZE = 16, capped by
rpc_num_bc_slots()), rather than hardcoding 1.
On the server, nfsd tracks backchannel slots via se_cb_slot_avail
up to NFSD_BC_SLOT_TABLE_SIZE (32), clamped to what the client
requested.

A client can still legitimately request a single backchannel slot
(e.g. with max_session_cb_slots=1 on Linux, or other RFC 8881
clients), so CSESS33 is still useful to ensure a server enforcing a
two-slot forechannel minimum does not over-restrict the backchannel.
If you feel that's right, I'll fix that wording in the commit message
for v2, e.g.

change:
  "Linux clients request one backchannel slot by default, so a server
  must not over-restrict the backchannel."
to
  "RFC 8881 permits a single backchannel slot (e.g. a Linux client with
  max_session_cb_slots=1), so a server enforcing a forechannel minimum
  must not over-restrict the backchannel."

Please feel free to correct me if something wrong :)

Thanks,
Zorro

> 
> Ced
> -- 
> Cedric Blancher <cedric.blancher@gmail.com>
> [https://plus.google.com/u/0/+CedricBlancher/]
> Institute Pasteur
