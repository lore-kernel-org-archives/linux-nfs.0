Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797656087;
	b=076GpmNwmemOrrDMSJ1sR7n3dl4O3pRe8ZgcbbZjpym/7HchenSVaATG22WV6CssbsES
	 ZwT73FUeFVY5B/31GC2w9I0LDWnnIxfLq7zhh2N7BA8cjCf7P8Pt8pKE1BQJmmtlrBzUl
	 LLJm33hF+fY+gWjXUExtO88KjPcW4DO26UDD1cozu3Jy9gCvSTIspfnOFi0raoV6y2+vC
	 B2wBOs6hETyhdNEw4oSSvidpNfsosvqva0MNp5Ob+/ipr2b95XEBEEbaI9Sxy3nIBJx2J
	 lMpq1yPaB9WzJszzKKKKNGFHTH+FmwZtULQxAj2hayPOhK4ZV90fr3v7I1NcIe+hppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797656087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=Krdjg5uzW72caF01JLxhxLXgVo2ErHpXSfQbuXq0MX8/hKs9C2b2Dl1nmcl2dmHTTbwY
	 +mxPbN5tzmhYi6de47qfZlobfa2tzoOTY2dmhjOwdQXTdOH8wSTg/y35D+1PfwblSMVFB
	 WuQWBTY9GLQ26QZgefIXs+HBPriNTKtTj6TY9m/NRDLF6IYQL1DyJBT5fGLDioFgWpPyo
	 OIGDQT3BsH8+iLzVM/it6p8Tb4uW1/ptNL3V7k/k0OOyXGqI2omCMFib0o2FP/PN/8oDc
	 A15igl9CDhxL2YOg+Pl7Nd08VSDJaxumxFaFgSnbCymIWrs/dS6jUkSQLxXG8oIICoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0CelA8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4DC4606A32D;
	Sat, 19 Dec 2026 04:54:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P0CelA8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3DC01F000D9;
	Sat, 19 Dec 2026 04:54:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797656087;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P0CelA8TLduiE43SAF90KcYtEWNMi0AtRSn89HQ3V3qcrSwmtjRjf8+XMaalhClFz
	 38z124pUEdQSL6z0AmQ4GQO7YWPGVxA3HzsvTSXsVONaeC26D6Z/oTVd21hDhkFD5K
	 geQWgOotl1/k/vqycNl8DSbxZXWrOtq/tNZ0Y06bf89YmxdxX7pvWIzg7u93bfgGBu
	 SkKlArIq1Ox7g/+GOPgofJUhJ7ychZCl0AtStc9FU2sfVn4gqUP1h1BpjF0fBPgumz
	 gBZNx3z/TUnpAadRTGkQmRirMGNpaW4cTpNyCdT9fzO8kKR5KEgwcccSMcx11z45DI
	 soa5WY+PQvPCw==
From: netdev-bot+sinfo@kernel.org
To: l1za0.sec@gmail.com
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com,
 horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
Date: Sat, 19 Dec 2026 04:54:46 +0000
Message-ID: <179765608625.382735.7220328433113036104@kernel.org>
In-Reply-To: <20261219044818.3929348-1-l1za0.sec@gmail.com>
References: <20261219044818.3929348-1-l1za0.sec@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
