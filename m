Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2ED606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K3ISxdad;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jPorvDWX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 58D4280D6E;
	Sat, 26 Dec 2026 15:45:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Str3E4relzRY; Sat, 26 Dec 2026 15:45:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6BFDD80C95
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299914;
	b=p92ddqjWxDjNMuCzxAIteh02UfK5qfeeERjRqW3vtI/pIPejqCKHufJ1oHFy4x80IXMH
	 wVZjQffbzWbjXC7Ouiodw5FVhwWWziW7iFkJ28HwTX3nEz2iEVwjPSgUr9YM4fdFwh/9D
	 zJ/vafRHVSr0XXJp6e4qMt/MssIQ47nBc9L7Y8GadVHQIe8TYqM1TxZ8oDc3IwtnwHH7u
	 zJNgP/QSUPEWOa+qKu/B2oHacii5npElCHIPROZyl+c8WFh1crFfVHZZclXG8/W/fD5BL
	 jP0Lf5DSj+pNFOrOC+r8SjPxXFx/AsGrQptiA7Rh2W2R003ZH7HQYMA+qRAAgyXXfEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=WFnQXNLk5H81ZsowLXaJmqzfAX7M/X7QyV8ttPIrk3U=;
	b=f8niWELHV4YuUzWOTftrPsw9Q4q4kmrhXe5CJo4/rG9K6WAFqRYKXd8JerqFAR7L4zj6
	 vNk19/YpZSH+fpLMhGJvOkl0Ezg48vzG9H8ye1TWm+EBFiJnC/dJxWFnimaDI15PfcGal
	 4PIIY9hs8IVkkNjvHpPdwLQ4jTJ9/9vuuQsPf2jC4dYIZNkwFgU/26AEcMO19mTKoN3f4
	 TVigySNmBBQK0n/K4vNba4xNWIAk0S3xvysdGvzRM8j3nCWxBHESYeaTXXu5OmHxiVMlM
	 fYLjMJYGzVKDYJnQkJk94POLLbhRqrOtVBfe3z+6tlQQqnCZAlYZnSqRalkh3hzDvLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jPorvDWX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299914;
	bh=WFnQXNLk5H81ZsowLXaJmqzfAX7M/X7QyV8ttPIrk3U=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K3ISxdadUdTRtilpdPk0mPnSrOgVt1UUvZL0nyCoSR8Y7nj51BRvs8/hadjS9vqjh
	 25cDiPhiJmo7b47/ttdzuc6I2fIZ12wCVFD3H18qPuqKQ1pbJew3NrklaEZJ4yEWDe
	 4upalfFDh8+TZFzhxjqIo7fy1b+Eumo5+EAQnkxL/lQy0ZgnZ532TX5Vs4z+abYBL6
	 WpO+iKZ3jRqdZO6TSQAcSTsWKD8SvEpuk/vsyIniIhMrc4l7og51IObSPFSDsBopIY
	 Ca0n52NRH9otp5z8lcRwrcGaZox7Zcn0OP3L0On3TgRlb6iHfJZOLk3fEDy3bvQIOR
	 NXwUgejd/3EPw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BFDD80C95;
	Sat, 26 Dec 2026 15:45:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1B46822B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 00B9080D07
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Dgn-isJZgjvQ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0B3D680C8B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jPorvDWX
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0B3D680C8B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:09 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxCx8CkUct6mhTxFxIZqS; Sat, 26 Dec 2026 16:45:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299909; bh=jTV//F5lFZIK3YIOs1/TV10yYqs7y5vMTQed9NIUf64=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=jPorvDWXg+iEIqD/WEXEI0LxcLmcXtWqEOpFEsbcQXA/bBDKXkqGu10d49oYbWss/
 c0kfVsCcwu8F3yTc998lWAiSckLb+P6AS1cvFjIPoWIw32LPcKN118wgmm06qtSkM4
 YTTGkFQe7T6cJJzgv7H0XveQ9Vus1FR5xZD5c+03I8cGohDIjtFQo8EDaOrx7KzKcP
 C81OmyAXDGC4pnuk1QxamxrsjkeQ+qPtTW/wuY5fCus0GReKTu3iELyoFSlhnjlHW3
 2G8UpYGNwB3uEeo4LGSw/+gIlPHq/+Rc5MXjwgwG//vyUhcvgQg93MGOFrS/PoD2At
 vzPe2HCTTZVuQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: angelo.compagnucci@gmail.com
Cc: buildroot@buildroot.org, thomas.petazzoni@bootlin.com
In-Reply-To: <20261113202910.3402775-1-angelo.compagnucci@gmail.com>
References: <20261113202910.3402775-1-angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 16:45:09 +0100
Message-ID: <179829990969.3125045.3828594970548830233@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKwGxV2YqGz2Gr4rPB0djAn4orfrYubRSkr2ObwUUAvSqNES0xqfRVXoZOS0zoWP7YNB7gC8oxbwWyrIhas+9+BEr0jVpCgQYl2keLnS7oXk1KJ5AOkC
 XzwT4K4OJ86ANwsrMR7RsJayJ20RAdDoLOqj67x881tsLYxFSSHzAPCIUZ4cLlqG2LoQO4MjJtAt5vsdZyJDxGqdd1z/z4j61dZKBHFWdzixbFvHnK+kb+LX
 YX7uAUp+WEytypn2qCCPbWZ/DuRhmnHcJMN2Pgn9gCc4Bkamm+xlBB1KEe8aOQOIEpnY7+yvzivHEHJ8FX99omXYZyaEzw/R43tS6AJw1yw=
Subject: Re: [Buildroot] [PATCH] package/pkg-generic: keep file lists on
 reinstall
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

> +	if [ -e $($(PKG)_DIR)/.files-list$(2).before ]; then \

I ran the two file-list macros with a package that installed a on the
first pass and replaced it with b on reinstall. The warning went away,
but the list still contained a and missed b. Is the intent to keep the
first install's ownership even when the file set changes? That also
determines which new binaries check-bin-arch sees.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
