Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF7D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QdF4a5DH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kC6JeTjg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2437C80C4D;
	Sat, 26 Dec 2026 14:04:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id whV6JVbGu-Do; Sat, 26 Dec 2026 14:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1FE2B80CC5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293855;
	b=lvDzdAqf3dlPkUB2i4IGlB2/2rZ20y1IFdhhH5kmddGukSl3i7kLWZk35MgY1Peh57R/
	 Io8RPVVBUFZDFk+Z8+WqeUrVmvjrv6ROGn3VZLOPH6p2QrCwveeYB96cwdeWlXnPtVUh+
	 zN+fT0K9c3owvF3eh/3bF9SaFIfJrOk8bMsGd9ncjdLk6ky50kKu0/WzoizRB42TlHaBH
	 mNYF47ofcoArFFjFSweJj+LZT4S/7xqzR9C0maMivLOQleex27y/Ng4u6r7S1uvpruQr9
	 4RhirAh1NYe+X3BtoJzbjPufhlyf06TpKxTEFxahs8Mhw3dgNzxhEFsXNgeR7q4RMgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293855;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=km056e/XVZ7OQKnqj+emtOoQPNOnseevKzRhDSgEN+A=;
	b=kRRZ8f/uEVYy/zpEueMQ/Uvxggy1vydVt+FHZ5QpXCcY3GacUSxcAbch8bICO7jHqeyB
	 VC/FkvivfSHB4gg6sKUpgsDJUkMiconaoSF7op1twVVkWyP+UjOPDu7MPokN2tIVct5qp
	 7JjPvyeKCxaVnxAd0RknCCmS2+LZVVXhICPHD0tEwYTBKuMX1WQ5xjLxCjQEJYS6XhiO+
	 FRglFY63D24PZ5rCFx9OhiKH1p2ny5Nd9J9DwCJ78oIj49EOswgdxuziv/zM5z9AyaDEh
	 /+btuXH57SXcdY/vhDKb+65imqK1ju0DYQna8ktmBUm1q5AUBsBTzCWapz7Gp/VHZtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293855;
	bh=km056e/XVZ7OQKnqj+emtOoQPNOnseevKzRhDSgEN+A=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QdF4a5DHL0dO8SrkfscGraV8VpZqqP5vP8OB/Dg4gYzx6jJ7a0oRqWUnmbvcM7CGo
	 ux0RtYUrQpH0EERIcczrGeLY4ClD2oOIGXkP5oTmn5R7ztIqrltC2gKuF3OW0j2xRF
	 VASFeGLJ5g0kICkViHG+FXTpoycbBiTi5SBcR6uy9gMqqZbd5bbk+CDz0EE1Kh7iiG
	 Ug2Wo8g+ToNEvkcJhBWRwKsPIxyqnfK4mOvdD35Ze+ZV/tlt4u3z9N0oEKOlXi8H/1
	 2nZIS1DNsFp7/4VLuPA2TDwXoY+82pDZwuwkYg5YDhWCQR4PZoNrRKjbcz5jXE6gjw
	 1RaQzyY0JD6Ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FE2B80CC5;
	Sat, 26 Dec 2026 14:04:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ED80C1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D39EF400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yVBFFWuD44wA for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A2F8C40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kC6JeTjg
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A2F8C40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:08 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNSxFUJXbYILhSNSxh28z; Sat, 26 Dec 2026 15:04:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293846; bh=qK51mR1VG0htB87jXzTVNrzvz50Qxbm5MseSjXq8q6o=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=kC6JeTjgYr+h8SlzvrPAQrrtj/52Vboat8f/QXXMLqtR/yAZJI7CyBDIpPUfckSI4
 2YnoIlZbWHhhVxy+Bvg1IrYVSUtE/YWwBNzNwRB57tiTNvNLH1yN1Kbn74f6PWYMrY
 Xyvm7SB1aUFRcY7tk7gu6QmYeLYQMS/6GPEVlDu/MuliKFGajcb+MGXvwWAVR8cz/7
 Irjtdd0zQUr8Ra6DkvPXkzOzs4aieXA7qrKc89qp8MQ/PHW04+CqBiIXs1bsOfVDjp
 yXi2ZsTDKa7ymRkxiA7hAs4ARA9U2h7AP5bPY/hFJxQsRljAqOF/W/fSoyBxCrnTwQ
 ePv+Ed6G8iiiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106134543.2997704-1-yegorslists@googlemail.com>
References: <20261106134543.2997704-1-yegorslists@googlemail.com>
Message-ID: <179829384663.2885404.13180579051059532157@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOCfPdmAtp2sN+skzJokQeEGDzOxostSQ/PgbRRMJSkyGGhAFCdLNdDzmCehmN5GP4pwlOd5cL+MPYz1Ph4uBq6+MpyuQ0+lKTZhhm0HAgS+mR1jgBqL
 qS4kVuHSYnSmXKwq/S27heYwaCjLihcqbYXyaJX5EaROqYfQIE8FLBhrNUlZmd4DQRTSCdGIRyCTfaewm2D7G+0uRx7chTrjeiyriJ89USBgJWHSmwXdA89B
 ErZo5E5S97c4woJvt79V/GpAGh+5J4inJdCFv7Jn0cY=
Subject: Re: [Buildroot] [PATCH] package/python-iwlib: remove package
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

Hi Yegor,

> +config BR2_PACKAGE_PYTHON_IWLIB

I moved this block under the current heading in Config.in.legacy

    comment "Legacy options removed in 2027.02"

With BR2_PACKAGE_PYTHON_IWLIB=y in the old defconfig I get
BR2_LEGACY=y. I found no remaining in-tree user of the package.
The maintainer can move the block while applying.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
