Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0736C606A336
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iS6uOkox;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=iLgke8Nt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF5ED60A89;
	Tue, 22 Dec 2026 17:46:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dbsM2zfcTlXC; Tue, 22 Dec 2026 17:46:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 121FA60A46
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961597;
	b=ZGzxEmRZi6Afvv1+c6eyORgR90iXmqeFSsmoz/TO9R6kpj09ZLpJ3oE0TQT+LZs60Ezo
	 90JuJdb+gzw5Dxpuy63ZkKECT80MXBA7YmnzwSgo/8kYuPBpvn/RZnUHND29e+sOOvlXt
	 K3e057Wsughc8OvoTP8h0F0R0Ivp7uL3P9XGkjPe/Ua+rze63682z3xzehtg53xtgT5bp
	 SRcPoihQti/sXCwSqmTlLFpqeg0ZPVBM9DoAr0cglf912Uf/XcodAurJ4+Sq+/zDW0kcC
	 gYNJivln6/SsiIb5FgJURMbIwkQZsXMb8CvQc6NBvei9zk1drZ+hYETDsglxCKU4dpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961597;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=c1D8YNLBI+b1s0AKGwiMrX3Wn0Evt+T6oGAurzgdi9w=;
	b=Yd3WOaD+e+yRiSrsbI+k0UsKQUk+GuvEuoZHaX72ibzjJhxrW5zvhtFXD7Y2mHZHqnDP
	 GUdI3sRdzf4rRKhni81Xyo4ISGinWaSbgB33eZPV6gDID6d4qkpDK8SpuQoL6/hGV6gKb
	 tXJ9peD2JDc8fn/gUSJeomM3RtBlpnh6hP/Q2J/t1KXQFSQELfTmJ6F7d5tRQ+sjjE/jk
	 tPK9DeHmjxoTbkOB3XuzQ8qK720YduqXjWhZZGs+U2Oz3xn32175seNvw3xSE8SoH8VB+
	 EBeh5hnmFGVjlqiaVlqsIsHNVl2YAtQZZq0XDlpiLAL0PmwrBK4r2lfjifGC6DeAnrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961597;
	bh=c1D8YNLBI+b1s0AKGwiMrX3Wn0Evt+T6oGAurzgdi9w=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iS6uOkoxNaCoCl26IIwv7VVFZJP64mLuTCOaLOyeyNMVI/GdXVI2lgTi+Lz7XB89q
	 Zoi/rsOhdd1s2zOJ8Zqm1lm4ickcQGj2CwQqvFBKJAS0s0DsuKkYKflFXaI/uS4UP1
	 vy3OqDIJQ8DhQfXUZIuIIWT3JWBhLTJs+00SiOKybUTQM4tlatPJCYEMUfU0yKudS9
	 ysZosIVIMIdhw/+m14JVZy2Op+narQ52DXfxvzPm5xFbMdviHIJoHsYhfRHAEdkF1y
	 P9yZv6g+INP2dGaLsPqMAIrDU5PpXSV3uwt4wVvnbQDvgLPuDjtxMwOAHoLoWo175j
	 Y1gh46hQv5OjA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 121FA60A46;
	Tue, 22 Dec 2026 17:46:37 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A7455352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 990C380DE7
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KufmNMklwkPZ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9082180DEB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=iLgke8Nt
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9082180DEB
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:31 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3wUxQJ0LW4Wdg3wVxeFpQ; Tue, 22 Dec 2026 18:46:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961591; bh=xwN79Jq4kchAVHj3JHdRZBk3pHycmLa1VPgtfcUB1hc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=iLgke8NtMWEgpFqSnaKOjHtDfapZJmDbg+ZzNAQsv59pcg+6Sw85ZNAphUzWfTBrZ
 rNmFt2+5i2GBSXkzKmfxL9M6A5Wj5ngKbEtrnzSt/6pk79PaWcfmzA868uSvIIRc+W
 91Uk4JXHM0ldVK+bQS6Nblr9p9noRJ6yZrL6lIXIEhIop13nQwKptLyrQjyCBJqtie
 vjKR0w8pNCoS2YehOeIC0vlDvCrKX2vgvJkM8r2MUmOjsPafanvSjl2T4cVs4mWuGU
 r8AawgTr6ED2rYgmn0NBSxm3uQU+bGZqkaVt7IUbw5eC8NTNEMlcsuGCUCb+yBY87y
 rbMyw8YzAEX5g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:30 +0100
Message-ID: <179796149723.934420.3603136236445039010@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105132258.1868556-6-yegorslists@googlemail.com>
References: <20261105132258.1868556-1-yegorslists@googlemail.com>
 <20261105132258.1868556-6-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNzXC3KtvFfx5EXkbXny/T3z7UhpAjalte5rnti0vrSG+RDd6eex0dg/Z/ZG/QSHZBVz+dEWZoJsk9JCsrLYKQQwS/oxx0jOykKRuiF5TtSY/GBsiaUM
 x5XHTgHOvCpwD6sFn6sZCxvNwJ15m9owZrsZAbonssaoaMUP1fZh3RIdPgmNnwbVWxtVItzD+MX54qN0iwYpzqd0Wl3YUTXHDc67bNydVgS7B9pIsTxYMV3T
 j1gNgAdJLe5uL4Fg4MZaplsszf0zM3pyBOVlMoiDCDjKPTcfciVCuu44H+Kb3zASNyHCC7yKI5tJoNWswkZN6g==
Subject: Re: [Buildroot] [PATCH 5/5] package/vlc: download from
 download.videolan.org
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +VLC_SITE = https://download.videolan.org/pub/videolan/vlc/$(VLC_VERSION)

I downloaded vlc-3.0.24.tar.xz directly from the proposed
download.videolan.org URL. Both SHA-1 and SHA-256 match vlc.hash. The
new site avoids the mirror selection step while keeping the same
archive.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
