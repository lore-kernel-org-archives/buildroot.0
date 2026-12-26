Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABED7606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WChRjFvN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NqjF9abP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A0C280BFF;
	Sat, 26 Dec 2026 20:06:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 456KvtX8cOto; Sat, 26 Dec 2026 20:06:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BF46880A98
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315613;
	b=OeBj2RZjsMNKEkKDnQhp0KEtyDRw7WKF4p4T1ml61IazGlsle1p832GUFWx6DUjjjPXE
	 uPkUiVLh/gqZmQGimJ4VBDgvhUwHVg9xtKk3kEruskbXclKYYzsx1KFpy+2WSeyda4sgj
	 N0p1HDF14v4O2lzZj4mdJIVUiMOgHbadQCpAUgvTnSjTwaZGwnKDryx771EeXN82COmQb
	 RVKJViGp1pr7dZwgEPCJCBsK9xpoAjgjewvWBPsUIGkRdZDXVlys0jLdPN7OTACieIwd0
	 FP6TYnXLdkULEoHkxINPdAyfz6UrT1mPshbymDB5uWvDO/uC9VFrapunwXGuFpXBH8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315613;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7oAJkJmmAU6t9B4JgLpWW5ektt/YFdyZoF/qWTyWFko=;
	b=i2RWjzeZkDsro3CXYFGY8hM2yCECbAseRVVqE5V2yk0hXk5UndK2mUlHY69pZwzHfEwU
	 8OfGVybAwsH3zp5i+XXw+70cyme/X9flfZeCQZOzqxBZoxrH/eh1tPkuYlSI3Wxs+YHRJ
	 n20k3mi21VGLy6xypxKQbAdNIJFsHtdYhwGWmhWIy7VKpX13GTDIj0PmuTl0nkIVEctf6
	 yaSpBc3wztBseYiEtbFXYpfmm8Lj2JwXkvpqimpp1UKUfHMR5f9ILxyXtbIvbxaczRAFA
	 W5N1SeE3n7zzokcbOStbhV/4xfsi9V2ImtDb/nV7MYdK9AXjHOymASRMqOxsgPpHv0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315613;
	bh=7oAJkJmmAU6t9B4JgLpWW5ektt/YFdyZoF/qWTyWFko=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WChRjFvNxeu47+xQvjT4YnBm6ClOppB2UzF4gamgHiGf8e2NfTFjZcp2jyWbfT3jZ
	 WrwDLBWN4ZcvT2eDEKBadiy92uZl5Tcj+DZx8yNv9txrd0dBQQzvvTIkhF0hGRK442
	 DdCklXGnaAcu6xhPdfhtG1pxv3uDzVXbyjq8eC/Dns4WnnXbyyeXUjcgDrmSRVqFwF
	 7Yh6uPDtDfszuPaBG6YpuI2WufKoAoQvZlbRavQHnIjI1Mcqo81vF5nm7CDumYXE3R
	 o4WCYO3cheXTsiFRQQ8aAp/4RuZPZv5P1M9mzxZXRXwCRntioi7A/d7qdBNnGH/89L
	 aiWa2W0ewq1GQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF46880A98;
	Sat, 26 Dec 2026 20:06:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A9CEA43
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A7B1060600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2yzYKG8L-r5G for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C9C096067E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NqjF9abP
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C9C096067E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2NxHzDNbYILhY2Pxi17Y; Sat, 26 Dec 2026 21:06:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315605; bh=f70zMzJ+7FlTMXED5qCP8v4MLolNBclhiKDEAc4uH/4=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NqjF9abP1lCH9kKW3TeM9r8+ZGnC5fkY72jOb0BLT1GLPd4pGiLERVECQ6T7b7PDK
 DVaTTsqME8OZNEe/c8TMVkVZA0hM0tMX8FCWIFC9ypRtv70Fz8MGz/oK5htRMJ1x55
 BJe4oI4fzT8EXQ/l7rksbFKN9U+lDlQRBIaSsMI/PXZOTORKp7kvgEZxxBgyC7tyLI
 HYMsPwa8525yGuu/xsgaXbnzGDgsiPiWZfaf5lVrUKl+DlVyY22wAsyisz3vF0q6Tx
 Wacy9qkq81tuPdyo8AOkowyfE84CeDs7MSns5yeU30Ott+L4krUouOegDRbul0C1EP
 L/epheTyhgDRA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Alexis =?utf-8?q?Lothor=C3=A9?= <alexis.lothore@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261123-host-cmake-at-least-bump-v1-1-4cd6aca989eb@bootlin.com>
References: <20261123-host-cmake-at-least-bump-v1-1-4cd6aca989eb@bootlin.com>
Message-ID: <179831560530.1338684.3072268762388098714@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAb+ABGHP+oVhCDeSORKuI1DLyCZT5pZnYlgMGJov4tdtynCDkkcOjFHWb6+JhHmdFanQe7Bx14u/m2OpHJUPEACOH8O3+PnooNA5wZDWZbySCF6chK+
 E6y+Co/Gp5IAEy2PUVlfmW9SspgZYkN1y4opd2+yuO3JimuNCcfaSzau/zbyHpqFKfDl64x41YvEU5pU6aM7rtXKTJH6TX4jYfU+iJaFTW6BHBChC2VXGATb
 w1t0mhr3Gotna6Y44mTWo+0CuQJC/uFeL6Q75GhihWE=
Subject: Re: [Buildroot] [PATCH RESEND] package/cmake: bump host-cmake
 minimum version to 3.26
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

Hi Alexis,

> -config BR2_HOST_CMAKE_AT_LEAST_3_20

Four selects of removed symbols remain on current master. I dropped the
following lines under package/ in my test tree.

    mesa3d/Config.in   select BR2_HOST_CMAKE_AT_LEAST_3_20 # host-llvm
    pocketpy/Config.in select BR2_HOST_CMAKE_AT_LEAST_3_20
    proj/Config.in     select BR2_HOST_CMAKE_AT_LEAST_3_22
    qt6/Config.in      select BR2_HOST_CMAKE_AT_LEAST_3_25

With those deletions, the CI image switches from /usr/bin/cmake 3.25.1
to host-cmake. The higher 3.29 requirement is preserved.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
