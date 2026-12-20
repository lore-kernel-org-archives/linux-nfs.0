Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751541;
	b=kdFU/JC1QyksP0cuC+3X43j2Y4RCYadDAoRceJ8asmHcrvnqq1ubjmQcRVgWcYNqZ1d5
	 YlNaAL6HNTnAu8yvOqNzOWUVsjBXaErW4qaxexZK6fRCjdvmP1Xp25kX4G9/SMnR7JEB9
	 YkQztvIrt0FIdS+hv96PgTvjtVuWeXkGm5vHd81qTGSpN2wn23gUyFJYRPPLPG1nxEITW
	 JHMJimnEzAbX6JmRdc8DumUPDnXZUXU/jnZ8zaLVb3MTVAH9Ake5NyHKOvdR/PDzh8j7N
	 6ZSfxCfcAknA1/VpBnBUhtP7OXLyuQ32ka88uf2nE3mUJhfGsjiqTOc4Ji1q2UdDc3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
	b=owqceHTo2L6XITkZYd6ed6F3Ez6IlagoyGV0GyQwH/vLNs6pSudwzrk6tMJzUBCNO9/b
	 PPOshFUplJE7x43icXE1agc1XqPPiK2qKhAxH5Aguf5rUZYHLkY53e8p1ZAWx1FEvIKgK
	 DSweBqBwq3o/SrlOFmz38l5fcartoAlhLFlik5jKA9NNt1f4KjLY7IMhDWgdjRAoFcrBH
	 /JFwSbugQQeFBgqsLoxl6rhQ0TxovS24IolwuSUd2kC2Ax4TiaenOsgOboEaWpGcnOclO
	 BQtPNwVNzAmOG9ArX+73RTcGzvRj3SJy3BYzWl06PDywKWJZSwU3BLZ5jJYIb8iQW0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2D1606A332
	for <linux-nfs@vger.kernel.org>; Sun, 20 Dec 2026 07:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2D1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hop9iWqb
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b74ecc7ac7so7728477b3.0
        for <linux-nfs@vger.kernel.org>; Sat, 19 Dec 2026 23:25:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751540; cv=none;
        d=google.com; s=arc-20260327;
        b=CISDMqdgXHMJQQ6zQ9tTh8lVIs3BRARHPT9BjB9LHJnOtmZHYA/wQlrdh1cl9abTj8
         7RK7TqfMq7in1f/qxwkMAooU2nxd6TqDC7/bomcS4le8spCDcrgr5OV51U0v8BE0t8he
         ZTvSZ91YPshinPSnqoTljCwi5TfRqPolxoLYQ+G4f9F0HjlDqVSw18ig9jVNlktrdYH9
         qB3rEQftfth7ARDbxrC1oT3L6fZy/3jE0a3HgJDhFlHcjoKSc2XfHjHNOa9sOGYsiAZl
         d3EnylmIJGbS9BafNcVAW9UoTwXJX5BEray9L5WPye8U76UEDET9Ji31c+28IIpTbVZ/
         jjLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        fh=l4ZXhh5e0nQv7cqEX1RV1rpNjMYEshw4ThbHfSjgOpU=;
        b=qrBpyviJoP003WPa3AvL7vJwIm//mDcjUuO1ygxo2VTERGHi6u959hOY/ttO/1msbY
         VAJJpu8+QIOT0zxiP51fg2rY2StefRWzHAPpz8YqhEmGT9qYoKFjUJRsht6INWMxqXy6
         2igjWHp4vn7DyC9AXPSzG02YPc9ggep5qjRjtb5AkfCxlQNfezf9ilS+3sotvjCCqCZx
         9TYD4oyUD4GpikeaIwW6ztN5Rs++lriVLHDvpjRz6nc2naOLdBxkSaitOdS24w/p9b0E
         OAyTX60aac4V7zB0bXhJjO7VXPZ5dEOZhSYpXU4Yr7hBmDEX/6qCANa9OxNnbaqVP4UE
         DMlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751540; x=1798356340; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=hop9iWqbvxSy8aAT5S3HSpYtEhEqPHrHsjo3LqZMxxT5qSw9OjPLDs5T+Uya1SVnBw
         U6RjVhUPAOzvyvcVWAqn+nd/wuiQs28Qf2QZzkdMfDeQFbz8en7pn5uxdhvQgRuCEpcE
         mbqmVYIqQ19APdxbiGIgy181VjKq/BSynLhjRAadFW+d4rkPRzP4z20GzXPDmUr2P1li
         9K6JMrc3olUGnxbC0M/eqnGzD9zyI1HnaMTSvgs8zXITgFAOaDbf+2mI0CIVjODk7Lvl
         UzKIJW6ygJ5uPBMu4uRQN7hE/lGWSkk5BOgAvLD4hzi1l2FaNtr50W+ms5Ci6myca30q
         DJ7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751540; x=1798356340;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YUQKq6zI1RqD3GP5tUVdQK4QtsoBh/sbXj/WjdODSmc=;
        b=ARPHQskAvLwz0VrgF+PgSoUWtwGD2BioK+HCKBArmm1YoeBmzOG6cuuizCQKEUjpmp
         eB4UvY7dC1JcwDyhpRSnq//mJdHkz9XHd/t7V79ClGBk7jgq9Rgn2rpmOHMgmqg2C9sC
         rQgsv1x9TauGNLctAUlpvFPGee77b+p84mFF5Q44Hn1/ePDD0u/s2Q/vPa0MSIAO2jE6
         oagdepIkNy3acpw98w4IPyiMVbJ+D/28jl+jK1OddykkYpSAVQDWGvCtt2javG03i0tW
         YVoIFY/8UJkaWMOAy9TzRB9thEqtlxc0+4I9o+Tk9lVNkUckt2KomILGdbkS6VUYqwCD
         +TuQ==
X-Forwarded-Encrypted: i=1; AL+hErGDu8+7GElHNQAsSBo0rjqedftEHCroanbKe/LDAlGbzjewHApG4fj4+11jvBzIc+WvMcSwI4Ogt9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwRZLQ6HEboUMlluOdHRTU7C73V9USntcC0SSKHYtDjjvjAi2C
	ZYQxtut+VaCtA7nCmmXmEUznFE13YExrKJBM68FmEMXbWfKrwTcAU7TLdHRRxrAllbZJlgClEtA
	O0t4+x9gX7w6ijVPCVpN/WjS0hq0AIPw=
X-Gm-Gg: AZFdTZf6o6IswJu3+PnWsBPasbiG9GPWOrI/SoDSjzoKrks4bWlOm286UTE+DTMl5C/
	ETeR4FhiD3qFPGUfdqRAIj3RyJRFQ8upXaAGdFFwQ2GwVMgDTZ98JBiuavYCwgXmLR22k9aswWQ
	60r+p3EzVXZ/EtP6YuN5TPJ/xgYB01X6CKZmMVPgX+9Re8IVKqtd9S3V+T1q1H6g8JcWmFGwrK3
	KG0h1AzuhX6uPp7+pNifySs9naqDmKsS9mMznPY4Fl5K6Li5JcSbtxDjbaNc1Iu8SOXt9N4HuLJ
	Fkt28Z8n5EuikhowJ6xrHkTd+6EgC8MKv1sgoGFQVf15e55Proa1ge6ASg6h6pqVDL3P9Vc5nL6
	L42+1PMksEspBirpcHZ2Sw3wQwzk6gFeGT/XdHFmIcQczeowOZBIYLlpbDG0=
X-Received: by 2002:a05:690c:79c:b0:8b1:2db3:b845 with SMTP id
 00721157ae682-8b8e4d863famr11272187b3.14.1797751540475; Sat, 19 Dec 2026
 23:25:40 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
 <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
In-Reply-To: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:25:29 +0800
X-Gm-Features: Aa3M54rmnZ8yFHf0nFYhCAv2u55WZZbQCcyGSllp90Z2hIPcHkc0ZdWr33TwLnU
Message-ID: <CAAwbnpeUyHWccPLsRFZP2XEWLU_v7qnqLu+-MpUmxxzGFh+6NA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:16=E2=80=AFPM Li Zao <l1za0.sec@gmail.com> wrote:
>
> On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wr=
ote:
> >
> > Hi!
> >
> > This is an automated message. This series looks like a fix, but its
> > commit messages seem to be missing some information:
> >
> >  - How the issue was discovered, e.g. hit in production, hit during
> >    development, syzbot report, manual code inspection, LLM or static
> >    analysis tool scan.
> >
> >  - Whether the issue was actually triggered, or is only theoretical
> >    (e.g. found by LLM and not proven at runtime). If it was triggered
> >    please include the symptoms, like the stack trace or kernel messages=
.
> >
> > Please do not repost the series just to address the above. Instead,
> > reply to this email with the missing information, so that reviewers
> > can take it into account.
> >
> > *IMPORTANT*: If you do repost (for other reasons) - please include
> > the relevant info in the cover letter or commit messages.
> > --
> > The evaluation is done by an LLM so it may be wrong, if you think
> > that is the case please reply and explain.
>
> Hi,
>
> The issue was identified by a tool developed by our research group.
> The tool combines static analysis with LLM-based analysis to identify
> potential bugs in Linux kernel drivers.
>
> These issues were identified through analysis only and have not been
> triggered or reproduced at runtime. Therefore, we do not have runtime
> symptoms or corresponding kernel logs to report.
>
> Best regards,
> Haocheng, Yihe

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
