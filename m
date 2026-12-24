Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BBD606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BjXFA4yh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oLBPxapt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ADC5E6084A;
	Thu, 24 Dec 2026 14:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CXiG3xffRXnX; Thu, 24 Dec 2026 14:04:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C7D0860882
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121061;
	b=RcWSN6ZgSvdeT02lrZ5UrWSRfUp8GSrFp2o2E6drmv2spDmjD4+tRQL/ghBecSnT8wW1
	 DYnEZkk3NhJIop1lzYurzZ0w1Sr37ocGUSYIlwdxvMoDKeX+cISw+ncrufjGu/vp5QEBA
	 uuCeW9qjh6Agv+O3REZKRM4BGSvBtCaYSK/bpQH9/iLuIh93Z8xut5yI5cgsyFTy2SD5v
	 toOfTPjbl27GhCHiI8vlTCh4XGwQE55slIVRbCMuqGojIp0oUtrI4URpu1kZavHs2mau6
	 lFYPcNJfcZnV3coZ2XFf7AKLiSJKQh+k/naeuQnziX1Ns22yzPKz0LJs6j1f/6nyuig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121061;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=sCmx5Icr/igx6d1kEMAjRfxkbN+aollcm7jx7zPOqlI=;
	b=tPcGzoEnkZyHP5+zhuVGa8QyfyEFNeu2dW7jep6qi8dr2zRX/v7aq7iH6i4ywJPYWbbY
	 dTYrwnKevYRiu6zSk+Q+5IjCM/LcULvmqR3I0+FFIkvxkE6rOXR7ZlnRDx28TjaCX2OuH
	 ahYrg+xMK1vvwTzm3k2q5otGaxLKq+Ym/MmpI4gKdqmoufQGaXiThLmX8c9MKcwALJdFG
	 P76+cVbopKwCd7f6VbUMs6FI5KbppNE27peiH0Q1YgzxijujnI9PySOMlrPX/au5la804
	 WbknF0/AJLMfPeSRL8atstcUuLJLSDIkQYIA0jV9DlhdnJG9D5HyUzUCzX0uHZwBnpw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=oLBPxapt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121061;
	bh=sCmx5Icr/igx6d1kEMAjRfxkbN+aollcm7jx7zPOqlI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BjXFA4yh3kI0bvuwVsT9oGPvawdmwWQlj3U89bZGRfVpoy9/PFiXF9s1LX0UQZopo
	 hSk5D30/edzzQY+RK182DUQlAPPHxozdSnyWk9DSXGBtuY6qqc2KuVquSGcTUkMsKv
	 ymqMLS9D/YiArtaVKoPKCslvkUMaPBj0JfCEYCMHmE/tKf0QEvx/r6Zw+Z/ZGeX4bi
	 vl04rHBulVqCnudl6o4T/HlFEJY1MG2PzGPE1xwMJzOeXmTY+S5o3EcySe2VEURjpZ
	 Hyrwr3oeVQPvhcfYycGsDzoQqGZAeOd0KfadlYix8rkUIvW/hKpCUdWCkYJ2JcxyIP
	 cEr8F1uGZxcHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7D0860882;
	Thu, 24 Dec 2026 14:04:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8144975
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 73C5B60714
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXBpG16-SOL2 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D73060757
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=oLBPxapt
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8D73060757
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQSxOobdiOfWgjQTxA8VO; Thu, 24 Dec 2026 15:04:13 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121053; bh=RNEq9IS6HzaPjjM3zk5+mDLUieO4EXt47fX8oYE4fb4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=oLBPxaptXfg55mwDhQMS3HS6DoDNuQOhcbEwzUUvRc28LA/dXdqCdxriHTRsAJ537
 lKSWXFs+J+a7/t5VqUinIqoHCX6JMbHnNx6SNkAkJlXRMOZexgTmhYyWfvYvSzgg+r
 zd+LMyEGwEGzEckGJOSzT8MR+1pHToX302ycoNYkaYJa/y7lBb+iQ233DE9YLU3zWy
 KALfq+hvobEVsrWYSA2R+IHKL8bkNiCm3XrULOER2YLXQZY4OfJm4+eJZHl20j5wnw
 ETsW3pT9NR5i8QwPzcjlukwjwN/e3BzlqBnv8nXLQ54n/7lV6Z090BFnAtXO35MkWs
 otrGP8PR2UQ7w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: baxiche su <baxiche@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241204065454.35581-1-baxiche@gmail.com>
References: <20241204065454.35581-1-baxiche@gmail.com>
Message-ID: <179812105330.3799525.9940296405998747161@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGB9ewpP1F9CpKA9VWV0e25PqtzUHqz5RiXPaIP7L6heMKwi0Si9qYTjoFsH4XohqUtgSyTqo/DEWqOa/op7qCxWlCkAlWPYe62FRXt6Kk6/d0t20YGj
 Jyrwy7NbjnhDTWbhMxXD45elFfAQS/ydomFHa+3XRFBSUXIjgLp5ERyNgumILlUVEJUWxkXqUXpMjtcbqYj1siEbNXDD9W1eAkiKO2PfZRDub0fQz940DkvH
 6yYpEHJ4KbPq22f7jeM6rV2Flw5Aki8Ug54t98bBYfU=
Subject: Re: [Buildroot] [PATCH 1/1] package/ffmpeg: add vulkan dependency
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi baxiche,

> +ifeq ($(BR2_PACKAGE_VULKAN_HEADERS),y)
> +FFMPEG_CONF_OPTS += --enable-vulkan
> +FFMPEG_DEPENDENCIES += vulkan-headers
> +else
> +FFMPEG_CONF_OPTS += --disable-vulkan
> +endif

I rebased this after the VDPAU block on master and ran ffmpeg-configure
twice with the x86-64 glibc toolchain. CONFIG_VULKAN followed the
headers selection in both directions. This covers configure only. I did
not exercise a Vulkan device.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
