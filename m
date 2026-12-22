Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E4D606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BuUV+LnC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mWI7kpi1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 377A960ACC;
	Tue, 22 Dec 2026 18:38:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hCNSGAiWF2rX; Tue, 22 Dec 2026 18:38:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1B5F260AAC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964711;
	b=fBdw26IdmUvPQZY0lOM0P3bEcQ0R/vaYvCt0qYpCLR+fg/WjwFPBjWA0uUUQIXMff6yo
	 ZVDHM3A3lwx9psyYY923gO+/YYUDixFsp6VDKTq4vJIikOBxTzWr0ZZeq67wK3A1F2T0Q
	 OgHYQylmxLvxmmRI0f86btxBOsAEdKL8Xk/VZ/G0zmhSChot+GZgefjDF5BRIB6O4BIM+
	 zPR+ocrF1BOA7g4a7YfxPYMMz5qyx9XVQyh7841GtetLnnImvOhWLDx9mRm0zP7hRjbEF
	 pYVjuSjknaey4WdneVaux+0QrMDVM3xYHIZ0oYJhNs12yuhQu0JNFjNPjOY8j0NppLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964711;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=s4CPg4P2L67DjVc5ftVD3UZU53Kp7xG3031WghmL3Ko=;
	b=bTj/yPSkZuSKxOekn1pfC86pNcsRjlseoOzYe9ZtM5gLbXnas7TVoi86dJqwNDz9As7Q
	 zcXi475l3azPGV8wMiZeud+k0WRC1fycHpIxzdg8o9jkrdGzElvGUP7w9NU9s6uLL6Dn6
	 zfj3oaxBenRGNKOVp7ZEQP/foWUENOJ+tldnFxmFd7ddWtMzD13Iy6wwN5GVVTxsC/W5S
	 k/ALU6BWXL4IwLrx5+hJ6ghtZxjTCUIc3muolt/AzEnUUG+U1u4CdN6C1oPY3I1x3ercw
	 JXA12RBg88rT00AGx/fW8D6H3zpRra9/qsKpzHYOeRjZuNgBVzN10MIwquQut5RuHQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964711;
	bh=s4CPg4P2L67DjVc5ftVD3UZU53Kp7xG3031WghmL3Ko=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BuUV+LnCZt5qOhWfKT8v/ydBJciHs70cmEyUtQReX5DEJ23v13cWg4Si/O62Z0zmk
	 MeSNbh/TQ1yhgT9L1+HUpS/gRpD8aIyRVv71ueBgKM1eCshKCB+HUgh8A5hDRLUBgM
	 0YGRBdLRgr15YECqpcsu4rc7YUanT6MjVsKRvYJicjRqGmUGMzbKVfs+p76xIrD0Cm
	 geJh/HV6zsDruX9AyA+lm3diSocpKu/zHOLdCiy2DqB80XfUmYDG2iC8Lk5amTghTc
	 vRvr9J+J8sXUJV/34FI7eTRtbCCW2RvMrTYqApjVDlDgA3d0OSdXHaA3HHZ+7042e5
	 dnsP6TZwUAMWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B5F260AAC;
	Tue, 22 Dec 2026 18:38:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B1597352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A3097806A4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IH7AhArOxeeS for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C166B80E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=mWI7kpi1
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C166B80E76
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:25 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kjxAVWo83fQg4kjxTWxI; Tue, 22 Dec 2026 19:38:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964705; bh=yCkyjhZoytVSRMhFD7sBn3ZIJvBx6jelPoE9TYq4uuo=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=mWI7kpi1oSKDx4AHCq2bTex42xDFlkvkzMAeGrmit9X76ya21eiOIojCg1yCv6H3g
 OsidYMHIRXKENaiy6uYobNGBKszurbZ8SmeFuRjdZR8AOOEJSN0SELMbb86sGJnuJn
 kTw+TyUYySk+BIfkBMp2a1hFQKK+w8IRzv97JTjNHGyI56JcGWDE6bZyEZXzjpFCw/
 YRUNlC+YkmtBeVYjiQ9DRU56aiwMD1aQAGsHAoo6kRTK+fYHqwxDpfdSmJ4oaw/k83
 Pso7WN0dYtkCv98mI8z1XI86JeFtlzy2qc9NrlPu8cCwMS8kUAxNMzLnly56mKGlul
 0+9itDzLVKNRg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ming.jvle@gmail.com
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:25 +0100
Message-ID: <179796467210.2252777.2372241132235007577@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260212141803.30239-1-ming.jvle@gmail.com>
References: <20260212141803.30239-1-ming.jvle@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIgWj182ext0TWamVzo9XmPwNP9m4bza+9uPFcr+fb7wxarPy1KlfhhLpIl5yka+xYd83cwTo2UxeJai5dbhE0L8Egw0JPFLxOD2CFvV+oiDHtuiMbJu
 jwXtnvVGP+bPROfWtrj9mET/i6MI2tDSxh/ABhHLipkmbRTCFcqeIkbnatO5tc/WdMsWNdv+Zflq7iS4JRFV/Bq7O9dNeigJz9zWntyvWvVoAilzF5qNaujU
 kF057Dn40Y8CKKnjwoYCXg==
Subject: Re: [Buildroot] [PATCH] package/sdl12-compat: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keke,

> +	source "package/sdl12-compat/Config.in"

I had to rebase this hunk because master also has SDL3.
utils/check-package flags the ordering. Please put sdl12-compat before
sdl2 and add yourself to DEVELOPERS.

> +	depends on !BR2_PACKAGE_SDL

I built 1.2.74 with SDL2 on x86-64 musl and verified that
libSDL-1.2.so.0 was installed. How do you intend existing Buildroot SDL
applications to use it? A package selecting BR2_PACKAGE_SDL will hide
this option. If the use case is running prebuilt binaries, please say so
in the commit log.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
