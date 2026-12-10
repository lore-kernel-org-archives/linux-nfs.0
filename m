Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887049;
	b=jDHQDiz6TQca0v0AhYvSd0rOlqegp/QsI87ens+dgqeHpcr3ERtDRMlmnVoMxNR/qdm5
	 xNgYRVzkye2pAWNn2v/SzWJLdBB+AQoJ7cHwLkiPAt0nEmss9I8FXA2a77FsHKr+cMnqu
	 kjelYvYS9EndCPVrJokOREtiz6+2WgHHkp/2yLxJ3P73JxewfRVi0Fig/IYZZy9xe5geU
	 mDy++v/wPlOZnyCI5EeESQzjxjTdK12mtKo35kdA0q0zxkG1G9Nq9VYUWbZv1ayWsZ/Ao
	 jeLewab/JCKxJ8lMRW6G9h39+EfriMORhrhnpPz8C6wM1wLdtbJCP80xgsB1/G6JCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887049;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Priority:Importance:X-Mailer:
	 X-Originating-Client:X-MBO-RS-ID:X-MBO-RS-META;
	bh=L4+BUPBK8V5ny8kQzPNr+XHfQ+uucal/EcEK9GlhkJQ=;
	b=EOs9a+ZYDG02mjGi4DO+WX5UfYgJCoPSnHAIA3pjNCZcGPxt9wNO6z4CRV3BVnJ3zwB2
	 iaKC99BqQEvKE9Kpr5/WYxL8JwWNI9hig/mEXB0qvKSLmL4Wj5e+dTSyd81d5CLLfBIia
	 eXNhYtg3Mhz5hDGF09Ss3GmrIEfujCuEGXXd62MCAJfVs3ugKgROch6u3HVK6KeYg03dm
	 dY0E8luP004jfWM5lI8KOjYGmE2KZyYNWuxHIz4jyuWQw9xT9ACLMXF9ktk4E1Wvqa2tM
	 pSAbJKbHdC4h7VcqQUET8hTOh66Rw4govPv+A/w9FJxN9bcvs3Kt/y/nNMUGNTunDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DpQc2gMl;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6486606A31A;
	Thu, 10 Dec 2026 07:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6486606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=DpQc2gMl
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jlPD52LGbzMm4q;
	Thu, 10 Dec 2026 08:17:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796887045;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L4+BUPBK8V5ny8kQzPNr+XHfQ+uucal/EcEK9GlhkJQ=;
	b=DpQc2gMl1Oqaqj4wAJCdbaLsBDUaLlruRpqEVW70ibaIDrU9GnI/tKj5nHyAXO38/G8+5Z
	5izu49ADjlytTNDjoH1QoPYGs7cfpGkYOr19YLLiV4HTvKF+VfWu4cHaeRt85Nt8EmZNuk
	d9pKcEcT9HaIaQbRD5Ad0luUj2Au5AiBBafoTJUSrS2pbRdDvLLoNlgEuScbFeFU0NbLrT
	/4PrMAY7tCnGj9jlhmbBxLbwI02eCpo6XMjOMdg8UnHYDqHSTcOKiBzdbzy2/x4Y3hICHc
	k5Q2Zjlz8xgFDCRzMW+Kgqt/sNw/x5NyaXggqFzBMNOnRrAuIkthnMnSRupO6g==
Date: Thu, 10 Dec 2026 15:17:24 +0800 (CST)
From: Ming Qing <a0yami@mailbox.org>
To: Trond Myklebust <trondmy@kernel.org>, anna@kernel.org
Cc: olga.kornievskaia@gmail.com, linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"ben.coddington@hammerspace.com" <ben.coddington@hammerspace.com>
Message-ID: <1128347891.444581.1796887044673@app.mailbox.org>
In-Reply-To: <da5c8e0939d3faea3c6a415f7d61a1977f8a4b1a.camel@kernel.org>
References: <20261208132521.1098556-1-a0yami@mailbox.org>
 <da5c8e0939d3faea3c6a415f7d61a1977f8a4b1a.camel@kernel.org>
Subject: Re: [PATCH] nfs4: only remove switch members in
 nfs4_test_session_trunk
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Priority: 3
Importance: Normal
X-Mailer: Open-Xchange Mailer v8.54.538
X-Originating-Client: com.openexchange.ox.gui.dhtml
X-MBO-RS-ID: 8e59ceb5133e26ea33c
X-MBO-RS-META: p8ybk9c1w8jw6t4xm4i9imuu44ibi8e7


> On 12/09/2026 10:47 PM CST Trond Myklebust <trondmy@kernel.org> wrote:
> 
> Sorry, but 'malicious or compromised server' is not a threat that
> clients can defend against.
> If this is an issue that can be met when using an ordinary server and
> that should be fixed on the client regardless, then please reformulate
> your commit log entry.

Thanks Trond, and Ben.

The KASAN trace came from a wire-legal stub server emulating the 
overlapping-device topology. I have no access to commercial 
multi-address pNFS hardware.  I tried a stock FreeBSD pNFS setup instead, 
but the trigger does not fire there.

If anyone with a suitable rig is willing to test, I can share the
reproducer.

Regards,
Qing Ming
