Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8914C606A33F
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rAXwr8ft;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=idw9Yk10
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A17C80E27;
	Tue, 22 Dec 2026 17:45:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s6BTfIpDGNes; Tue, 22 Dec 2026 17:45:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2926080DEB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961534;
	b=gGA47S0/xvgrl3kQ3LAd2mLBSpSfJUW8dUdGOmxpowJBH/SrdoLVgfWyb5jXiCU/RNVf
	 zxqi3UQPeWNd7X4Lc7DaO0xEZBwo2Y3i0RLnVUoiWT3OqqujVseI2ALf567tMVRDzsH/O
	 6sw2aR6O0UPSz2aFBJVpLKcVrIW+H5J4JjcIIJSbuVtYG9iG1Hd7eN/To8IYXHbzbq7iu
	 5jiiaAY5PZ1bIjb4GMuL+KI2EDsVcV59ePpuMgzlOCvFpxwFpJNzSXAg7FYtVObHHSSGU
	 jH6J8kZubwIhN7kQjds/2mSAAW4u3IiBp4uIl5qKKzHsJ0j3nD2MAc32QMJGENqQ0JQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=8iPfe9o7dOpvgAXVLe1CyX8gPhUe0yc6tnUN7rSnHEo=;
	b=W+449lF3EgtNmA/D7Itd3eCuTp7+yl3VORSc/G1XxqckqlbwRbdXv4hqEM9MIRrXouPA
	 C8dAn5oYmUXJU7nxVHerfm0VMdKqpRzbXb0aBrR2Ax7IqA2GjRSd0iTEO+WzdNYoEjI5C
	 KPWZgtCl6BuxnqB0UaulOmXNDtOY4AC1RplBoMy6HTJTw8aZTKb/i7m0Z7OipiuRksHMM
	 6e6VITaJxJf4Iyn+qY6Zx38rxKDjccZKKR0ZQOP8cZpf16PtV0jKIiOj8XU18W40N2db8
	 Nox7oeQfhvsFwrhkDxIXfNcu1R4lhVfRUEnbJkd95nv4zoAcsxcpVeiSUV9adnY+HLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961534;
	bh=8iPfe9o7dOpvgAXVLe1CyX8gPhUe0yc6tnUN7rSnHEo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rAXwr8ftOLnonMgFUNai+rGnK4ytivDHMtFVePAPUT2dDHJz4yf4U3wimvkjaM61v
	 1+BHX4ygsoMWKqAB2gTtxJhBETvv+e8IpeSAmlqzbbfk5vhIKeiOSF/6+Cx4DNyVdj
	 CxK2MZsjQtjrSdnF+mWCgbO1ySKKKQE+cWsJ6F9Rjgza50WmmRfgpMRjatw9/SKB2z
	 lqv4PxtqdhAvU0f5hGkaqaJ/6DlobQOjydOCOe2KhhVdbIZ/rdZzqKEOJN39q+stSO
	 S9UOIzij5TlO7yCTKJ9vcGcCE3MDCqpFkIuEO6klibFJ85ZtAb5q8wwwPnzvXWcRm7
	 uzKAcQicaP7BA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2926080DEB;
	Tue, 22 Dec 2026 17:45:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 838EA105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6936F40661
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5y_OjKlUOpDQ for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 745CC4065C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=idw9Yk10
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 745CC4065C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:26 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vQxQITaW4Wdg3vQxeFWX; Tue, 22 Dec 2026 18:45:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961524; bh=HC1fiVtpSgj4vbERSEjAP6VizVhUc1cpDrQIchH2A5Q=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=idw9Yk10TeBrlxdMvHv5Oi2NpQAv9bDK2x1MHTq9H/8Kq3DIqbeH5OBDEQkPRvEPg
 rdXajRU8xaF2jOFLislGM+8IwQfCGkLrAzDgvgGB3kZY9hSis+Oz/t1nQJxzEG/IB8
 67IOqwwyt8pi3JlL+zQLyFfAhFw1xTuqqdC+M6hbEJw4J5a9vvebDGsiyQKXfT+OuQ
 Pq6bFOOeAssUTnwFaq8hZNfFHZG8IDZCSBVsASfhlevNVaDTi7Fm55t0uwPggcI81b
 Usq8jL3Ty6+B+rScdxxxjQIcFgOVPc6Rih5uolwPDm6Gslt0R0kl7Hzz0Ntu2jGSQo
 Y4b6qah26QQyg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:23 +0100
Message-ID: <179796149618.934420.3501716436954951177@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261005142018.829730-1-yegorslists@gmail.com>
References: <20261005142018.829730-1-yegorslists@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDoCIMeKOaSb8PgvteaN709jUx9oEDg1o4lhWuZH/MMcr7QiXik9IvITH7XOtT4in5fvBpfdsG36QFHLtYd0Y1ONLZuxj7n3Kc7dDIcNzoShLE9Y2UfZ
 lIOLbYZb0QN5wfFaS3Zu1gdHuOjn/3fwtXevs07hT7dE/oKZISGcypJralWeqzxrx04v/O5IvJaJvUmWyMkY8ziLM73I/Iz4NEkC/hWnMHouZybCsaHq9nTh
 QBdyl98b5vxuWMFScnJl5QXWamTd8bbLx0fQUH7CN/I=
Subject: Re: [Buildroot] [PATCH] package/qt5/qt5opcua: fix build with mbedtls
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +QT5OPCUA_CONF_OPTS = -- -no-feature-mbedtls

I checked qtopcua 5.15.2. The mbedtls feature is detected through
libs.mbedtls and the bundled open62541 plugin uses qtConfig(mbedtls).
Disabling it explicitly avoids a dependency on what happens to be in
staging. This also keeps the change local to Qt's bundled backend.

I checked the qmake option handling and extracted sources only. I didn't
build Qt.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
