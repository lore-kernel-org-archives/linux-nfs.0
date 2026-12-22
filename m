Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975270;
	b=ftDF54HTBNWD0rCfWFliM4FU8JLGTcfgx3aF46W7JCTZDpIjY4QjIbFfXkSRX2NRkMX+
	 pcmrPzEG9Nq1x1u4vcRFU32Pe19tf59VqT9/JiTqGDt4+GpWeW0VkhbJBzcr0O1eNVF7v
	 BCmx2HwGV9efd34egA/xOiqmTr2aqg0yBA+Sersx9hvmsXZljzOg6930DAuf7ZYYD9+BZ
	 sk6bbHzqfxLAA1wxi9cW9s70hj9o8IJMNLfOaaJ4Tu4eDMVU9cRx+OxzV1x+XRL1Qt8e2
	 QKQGpwKIMC6y1RlfLkJ1k351u1K0eIJER5RNkSXtpt4CkSceNhBXZfxR/mWKgljwzDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975270;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dDYAxa1iASQhpNAnCNHXHbjSnYeEU5Lsy0krpGLAAQU=;
	b=zy9Un3Fz0sQlJ+MiNjbUcoVwlgBR2F3RxErgdkGP05FTGY3JiZi8OVBjHgudRiIRoDPo
	 IOUjVq2a2pmB2EhnOz1FjZe//T0Unvs7KV4CGnjeBIL7ptLZVWb5GAq3J9zpyZurfR/FI
	 d/ZeNphEN0sHVFkOUE2PwXpsZbOO6nvScJYXgNg28LI000v+Q9dPu+9lgkyT1BM3jT8ZI
	 0hbonrDahjwMLkQiJ5y7rqVOvdMvMs8t/ayUvI+hj7+si58P3yGdOFgI7zTNnCYtAjIcA
	 QWPdTVCb3mbSUHK+eZRZ6RgWeU7WzWvshdOlKhSpSJU/bmolj8+hhyr80ww/fJMxxKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqttcfco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EA5606A31A
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 21:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kqttcfco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58C2F1F000D9;
	Tue, 22 Dec 2026 21:34:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975269;
	bh=dDYAxa1iASQhpNAnCNHXHbjSnYeEU5Lsy0krpGLAAQU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=Kqttcfco0xf9+btqysvpEJ60OZw++wUhDGOaYPMI5SaBRlEjE4ZuowAmkYpmRhEat
	 nSU3Gh/Wl7FeTCsnNLtyCmzI11nqUHfHywn/L+AX8rYrax0hWJK0hsK5MJh+X8My4m
	 TYTNzOajCSRAOH32du07oadYnhKLNjdWRQ7Yf9Skrg8ikqtJA3GutpEbQVwdh3rfLk
	 u/MO3bLp75EqIvfcNYwJyDT68vKTcOC+Jk+CC6+DzofBDdTjbD/KtckLRJE4g5DdpS
	 rw5bGRnDke2dcA/7AYe13c2vYxFznJ3Zd937qBYKzrxJaAIANUx1AyB19Dzfx5Bbga
	 R3+Q3tFUi6CDw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 8EBB1F40066;
	Tue, 22 Dec 2026 16:34:28 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 22 Dec 2026 16:34:28 -0500
X-ME-Sender: <xms:5Owqa57R8DuVuqtUd4Ib8CF6J_fC-Gy4h_tuCYn6-rS3ZicXyfuxqQ>
    <xme:5OwqaxsIFP-ztDZIi6Th8P3VqhS8sslwdYjUOi99kV6cuEiQdpSznMlsxL0zYxUp4
    nYSFeuhu1JkX0zrTaT1FaI25khDX0bAhzGPINtZLSAY3_m0Qgc5Fm7G>
X-ME-Proxy-Cause: dmFkZTGId6D4OicrO09f6p6p7L5y547pgIHIgF6ORbYNU3dLhSN3a2hh6yhC01g/hMXXSA
    Fu9LDP5QK1BOsVYXMhDHmhE6PfUGu4SJk1ksHtV/Q8nCJ3tIFPhZbFQgnOW26eG9PYsaYN
    78kKzuISKak3UCuweotyUVbUQfJjJekbqdYnr35lYmzL6ehvcpRMTbxyyRFIexKUj+TUw0
    iNqmeRCn4xWy76+KKtnJGLXuXGN+XEp/qom40jlcdYCyjfrdSSSTeIf2BuXRnV5OVNiuXK
    xGCifgLyXSmlcpEsaMHiD1ASHfngskTtbKGffPZUuFs4RbQZnGCBwhdbmE7u4ITrT43Bbm
    c/rI6ro+QS1T+pQlnTaMwGfQJT7qRY5nh0jWOw0QSTDJRZA/bE+ppJoBRPlUEUEFURazkC
    /o6MgI7hkXUmP3ZAB0WF7cR2nlgd8QyMuyUk+mOXP20BNVyY6yeigTvQaof1p882cdICNQ
    uXdwxBEH4a4jzX83kbam+zfSSLNVLWWNHaimwBYqJbicSBEBufKLaIjcdOXXa+3ZkQulZJ
    0s1ndLyJq2bqonUzqrWMGQ3Aef6k1NmhPnchH4LUGv7xtVlxodcVAIC/PvlBbQ90NtPvHJ
    YIqmwuczV2ZUqHVHZIo0AkbLm95K4Uh+1vYRnw9vBO5hahT82T20fQjK7Fdw
X-ME-Proxy: <xmx:5Owqa2igMtozZaZ6WyMoeu7MICPOEI80dZGlmctZLKBzCHKDL3i4qA>
    <xmx:5Owqa03Kq0yFI7LNVvGvyPZFGxGA0jpa_FSBMibOPn1f9sK2nIjx3w>
    <xmx:5Owqa4iGI-9o68n0Mu8ZIygrHDN9dwszzCbmulZagNBsYaVmcT3Kiw>
    <xmx:5Owqa8fF9AAg3t9Kb1O8vG1O0UN3XcUrJZALhEeeo4PLOVVVG9VwRA>
    <xmx:5OwqazkTSL_Of0e4HT6MonJwzS7xWiYzp410_zpWD2qd9STHLq6JkQd9>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 68A90780070; Tue, 22 Dec 2026 16:34:28 -0500 (EST)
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
X-ThreadId: AkK9xiJcrb7R
Date: Tue, 22 Dec 2026 16:34:08 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Rida Shamasneh" <ridahani@gmail.com>
Cc: "Calum Mackay" <calum.mackay@cdmnet.org>,
 "Jeff Layton" <jlayton@kernel.org>, linux-nfs@vger.kernel.org
Message-Id: <930d1da5-6e74-406b-990c-92491cd43e9f@app.fastmail.com>
In-Reply-To: 
 <CANkg2rMRTCf7Rn0-TD5Dqe0pu4o_0oqafOKd-FUiC3V3q-TfEw@mail.gmail.com>
References: 
 <CANkg2rNRVyYLYLaVnCz75nYvC0DAKrphNazX1Asacf8MuBnxAg@mail.gmail.com>
 <525d6d4a-f015-415a-a4b9-9ffdbb8966be@app.fastmail.com>
 <e3e8abb9-caa1-432a-ad3f-335106fce817@app.fastmail.com>
 <CANkg2rMdsNvRnccvEQLAcMw6udvLOggpumNWXdL4MSRKwn4xTQ@mail.gmail.com>
 <CANkg2rO8NOJmUph8AGc81_HhY8p=awDm=9iNPbJ8f_AfuDsj1A@mail.gmail.com>
 <CANkg2rOxaRAr+mfH3hP79pj-0NrGDkbZEf7B=CaXc12qvi+7Ag@mail.gmail.com>
 <26c6d72f-d5a3-43df-abda-8aa5a9ff5f4b@app.fastmail.com>
 <CANkg2rMRTCf7Rn0-TD5Dqe0pu4o_0oqafOKd-FUiC3V3q-TfEw@mail.gmail.com>
Subject: Re: RFC: RPC-over-RDMA client transport for pynfs (testserver.py --rdma)
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, Dec 22, 2026, at 3:22 PM, Rida Shamasneh wrote:
> I noticed that pynfs-0.6 was released today. Would this be a good time
> to start discussing merging the RDMA support?

The next two weeks are holidays in the US. As I suggested before, starting
in January would be best.


-- 
Chuck Lever
