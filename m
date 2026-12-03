Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311931;
	b=lpfJk2q8DHE88eOu0VfP5YLeWv0yHBuWFgpyzlNkEkQf8KHO52n7QDZRKU18c71h4p4H
	 AIiNcHC1dDUgQNZK8am9J1XY3kOeMKWJSthodchFlJ/gRDZFtalKB0xrHH+wCXrRCySBy
	 FjRa2TtIUs2r9M9DoirwI/hbiRm+80BBCO7S2y+toP++R1jmmxgqzV6N6eG0/hF9doTQi
	 Xv0q7wphVswOpy8tRhz+18o4Mlvu4RTxYOYZIrJhc0w4xfserHUemOFPG14wpxrQbXxaB
	 QmVC/rm/7sG8mDt9L7V/clG0pkfHnbxXdpRWTvqUQ77P1pumje7uS6Tsb8OlfxVhAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311931;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=iRgCcs0mOeDYOIXlo2e3kFUwQJDKpu7JxNnPMGBK8qk=;
	b=pBtQEKbwu2MUsGXKsugKkCHTpYOH2XPQzlUeh1lUj8Vzq61S8ztWTtTh59o2coOCkUfD
	 FVJ3DrY5VaRbE1V3KJ/NdQfhHi+4b75KapYNHsliield3gFpkKS3SmlqM62WawhlrQE4a
	 AJFKDLWAEByP7J7r8ztYB/EndxayIxLbd89uxMRk8Xe9DJT+bYFQGspr/WuyLHLaIrK9D
	 Kt3dVaf7AzA+nE6SROUIzlaVyxj2Tyi7erPpvPmtIsAq5fsFa0Zm0blFhNoFf05aY4KEC
	 m1asF4HFTivVmALnCwTKb8xxpRE7iKFKMtmLFcd8Sj+I+lNjlnwFWGIyDfNeuJwnTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHd0pcM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B46606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 15:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHd0pcM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37B331F00893;
	Thu,  3 Dec 2026 15:32:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311930;
	bh=iRgCcs0mOeDYOIXlo2e3kFUwQJDKpu7JxNnPMGBK8qk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GHd0pcM9qXwulx8+EQTTi9PNO7SfXTqh/zevHfRSyx8xjDcfGYnWlYaXi9Rn/rbzi
	 pbPh/DXVeLeyFRNurYbL0RDnyDmU5/YYnejRQwo8ow2eu5Mfggbod4AjRyVHaCooHP
	 dIgP6Gh3KWt+Ccqdpsa9dB6rB722JVo8IsV/oPV7i3PEa5z3TpnF8/U6UDIEhfVhJd
	 k0Vd10UrqHDVk2AaaAd2mann+YN2q8QO0dUfhtBySUkJXMy3y9CnXxxKxZS+7J6aq/
	 i/TMgf7CkXVGz0Pp0HxX0RJ0+xFJDg4+jggXHopq0Rm+HUnMUWaScn2ei/1DKwAEfg
	 lAJout3809LzA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 76E86F40069;
	Thu,  3 Dec 2026 10:32:09 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Thu, 03 Dec 2026 10:32:09 -0500
X-ME-Sender: <xms:eYsRazi9F8LDIWazdVILMe_CrIi2gH3l99_JYSCwVlR-GHH1dTN5_w>
    <xme:eYsRa620StPXMV-eTP4Xf-Xf5irvao_igqK1LyXY6EVhgTNKiPiw-X3-0Vf8exGYn
    CmHGrHF8Ujji-Qpmj6Q_9IF1di8JgE6i0iHYDUYilvFHHbsd83ib74OtQ>
X-ME-Proxy-Cause: dmFkZTFVFLkZdFL6Ks8ZXCz0n0gzveTMbc3s01b0DE3CKZkzPOxPBbeOHxbFeNwn3YazrT
    6kKD7boylAuSmIas4JpPs3tAqxkvYhx+DR2nwzcUNMsMvDQtbgFsHTfdZIAkTkMjEsH3BL
    r+BAnrwm0DobAgzuwKBD4OzLchR8tXyv0+eX6I6NeZclOuLh9uVxvNpveC+ZVIFynAx2uA
    9tPmnBTmVoluLkQyjocNCw8RDbHhhKl/ZESvkyojvMlEN3T5H1VijJuheK9JmqzYsps5nL
    7nqc2PuvABiR180ucDNPzFwRzqeIE0lGyB8aNjmo8bxDLZsueCQTXWLeiF5t8nCvng4MTd
    e+yv3jdMpbaJkgIfXw+gqzAs1AOK6KwLEZCTQi8Gx76igXsVdgzzgU7kPtCK5PJZztfwEg
    wUNbh11VyOdoydQo08Mu7g4BF6UeM1mj/KRCGXK2ulJpNgL0DZc5M9vZS2Y4MgbvaAFkZL
    3pMsWEOBBwDjid2jhQPheXojTlXYMkH4Ou6GV2SA4NhCaFzeMeQ8VA6U8EZUgDRLbcW4Nc
    b8M8grQsY4kQcrEcJ2B+oNazNOoGKCTdAsx/t+Jb1JNkQQv3jcW1xqkgQvWeMFz2QGcKuq
    X4tCZXn40v/KwxRRBBA7Zn/3ije1HwRJWsRd3dlz9digZNpjbYX9Jbht6jug
X-ME-Proxy: <xmx:eYsRa8_ODrvdZzscMLXfYHB6RDq4D9ug3hojC-ercCgnhn1dOEoJ9w>
    <xmx:eYsRa8eLugRxa4juOqDW5YcTQ0xx2JbOhLGbTX30-C95f1LeJTSe1g>
    <xmx:eYsRa1HJ13Qy3KE0cG-xBuIvi78Ud7ooYUpI7lliLrlXh4piuOlmdQ>
    <xmx:eYsRa6f-_H07giUL7Ifg3ddXVhl4J1XvltYOT0kvJdjVl0C1zkLyzA>
    <xmx:eYsRa_GASfPoFQjShMq0L9UulzdbwgvxJCR2xYxAY7fhvEvBLGLYhDLB>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 53078780070; Thu,  3 Dec 2026 10:32:09 -0500 (EST)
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
X-ThreadId: AkP-b0qOoiAN
Date: Thu, 03 Dec 2026 10:31:49 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Evan Champion" <evan.champion31@gmail.com>
Cc: calum.mackay@oracle.com, linux-nfs@vger.kernel.org
Message-Id: <651468ec-16d2-4f08-b424-f12fcf660651@slotpi15m67>
In-Reply-To: <37505443-B677-43AA-894E-026D4F0B5D5A@gmail.com>
References: <37505443-B677-43AA-894E-026D4F0B5D5A@gmail.com>
Subject: Re: [PATCH] 4.1 server tests: check the GETATTR result in _testCbGetattr
 before using it
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Evan,

Thanks for these. I'll apply the BACKCHANNEL_CTL patch, but I'd like a
v2 of this one.

This patch does not apply as posted. Blank context lines are fused into
the lines that follow them, and git rejects the diff as corrupt. It
was sent with Apple Mail. Please send v2 with "git send-email".

For the resend, rebase your work on the testing branch of
https://github.com/linux-nfs/pynfs . Commit 7dfe6123e6b4 ("pynfs: read
the conflicting GETATTR's attributes only after it succeeds") already
fixes the AttributeError.


On Sat, 7 Nov 2026 11:06:41 +0800, Evan Champion wrote:
> A server may answer that GETATTR with
> NFS4ERR_DELAY while it waits for the CB_GETATTR reply (RFC 8881
> section 10.4.3)

I don't find NFS4ERR_DELAY mentioned in Section 10.4.3. Can you fix or
drop the citation?


> +    tries = 0
> +    while res.status == NFS4ERR_DELAY and tries < 10:
> +        env.sleep(1, "GETATTR returned NFS4ERR_DELAY")
> +        res = sess2.compound(getattr_ops)
> +        tries += 1

sess2.compound() already retries on NFS4ERR_DELAY, up to ten times at
one-second intervals (see nfs4.1/nfs4client.py). With this loop around
it, a server that keeps returning NFS4ERR_DELAY holds the test for
nearly two minutes before DELEGRETURN is sent.

That includes a server that recalls the delegation instead of sending
CB_GETATTR, which Section 10.4.3 permits. The test is going to fail
with "CB_GETATTR not received" in that case, so there is no reason to
retry first. I think this is enough:

    if completed and res.status == NFS4ERR_DELAY:
        res = sess2.compound(getattr_ops)

I applied your change on top of testing and ran DELEG24 and DELEG25.
Both pass, but my server did not return NFS4ERR_DELAY, so the retry was
not exercised.


-- 
Chuck Lever
