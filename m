Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703AA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sxufVJgt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OvJr/4sC
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 28A07607A0;
	Sat, 26 Dec 2026 20:07:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0JCg7okOy1eu; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E543D60699
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315655;
	b=fUpdGyzv7NHsijl8NflRSnGfyQAe4agAB+0hYEX5ikU3CrS/pmW/TO/qa8K3Zj7kFL0a
	 5vwo+Vkibf3rLKMHMOsyYGSJwcwni7AtWKjKJVFwNGOFZOs+dIJoqtJlvFsC0abZAeBAs
	 EWJo61dV8xw5GPxuRTtBEZ4n0F9vRGYOheXpvupsTyca4Lj52aEduaMSf7No0JR4YqQfd
	 42PhwnFGGKDF/EkuUPWn3PzQboVGxqbVZh+X21fjHcwMiuddjRoiQtQmhnKphYlPHXg3S
	 6T3vEOlYmYN0lGPVC+3es3YOC6qjAiM0evLT/hVnjIyoftQXpmoF6OdCaqaoSLyw6Ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315655;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JOHcezDa8PdoPiunqWXF2avPdb3VQPdFh/ZGnlRC+HM=;
	b=eowpeI16L4zONmvllRtK+MyY5IvEDxKjRJ4tNPtotTIL1H/3CuKnvC5QLPRq4Bf78Qry
	 WmrOtakMZQ8GZFQNq2QbDPcErAoTDABuGeojZ1YK0fPf/hgmVgZ78a/jGmpLuuc4/er8R
	 Xzfc9CzqQRMLGH9vxYs/Jvb/9u65dztqez/E0Bh4DfYT/7UeuLhOcjVlitkoEC9JxmO/V
	 MPBwSoa9i3GRWZnOnyCO3PdCN3dzpVVU2Zeg+czulFrnBhzFtN4UhoR/y1KfNpYIz6Itg
	 kG87KYNjiNb/6RXK4qtVa1eFHzhumHUp0KL9g+V2XLNCR7xCIcTqcMi25PfEr5HbZBw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="OvJr/4sC";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315655;
	bh=JOHcezDa8PdoPiunqWXF2avPdb3VQPdFh/ZGnlRC+HM=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sxufVJgtotwafPMR/7gTUiHPgGOXhB34rYnyM8yuJGOi6GCbBO65FtFJ2V6ouJrEc
	 uUB2TgPIy/64l/lD6whJGtHDQMbSShx/50qgMQIIO8rU615UklJBFrfgEtq9HWlcTc
	 B4mRBY/agi5Pn1aZpSu169fdcK+9EoHvP6rI17pVMoT7zIAamN2Wyf7yovlmFPyb6Y
	 qX19Nv5SLHlfddHcaehgpVc1UAMrVNToLGkDbX1pFjN2nc2M8xXP5dOZ62byihft1w
	 Yx6o1L6DdJU5Yr014nJoih20Bfw8NpjbWnwGihpqaon+MzfSgrDqfRC9y6rnaHdYKm
	 9iU2gbvbX5fbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E543D60699;
	Sat, 26 Dec 2026 20:07:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BF54343
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B15C660617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x_1qM5v5BL7J for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D26A0605F5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OvJr/4sC
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D26A0605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:31 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY38xHzV1bYILhY39xi1Bz; Sat, 26 Dec 2026 21:07:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315651; bh=rl2I8Nd1qNefshdcO/CVAxR/WAoyn65POH5BR3pwn+k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OvJr/4sCykTFpe9izpXW2UUkvtISFAVuA4da6B7OXrfjPR8W1h7+ok/r3pEuMxC0v
 QVdMOoCNyuZGTJDOfljni8kGhQFMFuqfelwNHCySslOBDobjhGDxVoGTtIF4HS/PLf
 Mij+2nJnPGHqEMTBu9L6JDOSUO7mQV/PpdY+ylI3HQnpZ6IwnEt+AG18qds3v3rkeF
 vOfuKyEEB6TPV/hRSAH4jXW+1HCjyx1ISOZRfqDzIi4HeiJSXwexXRNyjY80zYMDJD
 JUWalss+N/7Xkln3Vfdrb13ro4wuGErOjoomJNUhiH6Cdxd5NMut6ktBM6CL2jYbXJ
 PW3H+vhi7PRPg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
Message-ID: <179831565144.1338684.459636747494810680@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfL/IpyksNYOuQ3iivSZN/gvgxXbRE19Zsu+arL2BKr+d52aNj7/V1x4JdkhMi4bF1SP78BXfKcoAvOmwPYV50j+9kNENPk5KgTqyiO6gVfbWIuamlt5Q
 yB/JWok2hQ2nLMmXaRfFfnxpgK+j7CU/dIHR78q4XYnFpRwIG1hSCcu29dufHajFX8wU9CcWQaqstvKH7S9XTKL0tclizMBLHkQYzBeQ8k0ZUEfq0gPhECUG
 Lz7rvwpdD2lRs0g4c3dpy5wYSKgEvFhofXO/bPCx3ABceeungZnlWNXw1P9BHVCc
Subject: Re: [Buildroot] [PATCH v2 1/6] package/depot-tools: bump to version
 25e7767e91a5e7f3209c947b07c52e7a45dda6b5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQWRhbSwKCj4gK0RFUE9UX1RPT0xTX1ZFUlNJT04gPSAyNWU3NzY3ZTkxYTVlN2YzMjA5Yzk0
N2IwN2M1MmU3YTQ1ZGRhNmI1CgpJIGNvdWxkbuKAmXQgZmluZCBhbnkgcmVtYWluaW5nIFB5dGhv
biBpbXBvcnQgb2Ygc29ja3MgaW4gdGhpcyByZXZpc2lvbi4KV2l0aCB0aGUgc29ja3MgaW1wb3J0
IGJsb2NrZWQsIGdlcnJpdF91dGlsIGxvYWRlZCBhbmQgYWxsIDk3CmdjbGllbnRfZXZhbCB0ZXN0
cyBwYXNzZWQuCgpEb2VzIHRoZSBzeW5jIHN0ZXAgc3RpbGwgbmVlZCBob3N0LXB5dGhvbi1weXNv
Y2tzLCBvciBjYW4gd2UgZHJvcCB0aGF0CmxpbmUgZnJvbSBIT1NUX0RFUE9UX1RPT0xTX0RFUEVO
REVOQ0lFUyB0b28/IEkgaGF2ZW7igJl0IHRlc3RlZCBhIHN5bmMKdGhyb3VnaCBhIHByb3h5LgoK
QmVzdCByZWdhcmRzCkdpdWxpbwpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpidWlsZHJvb3QgbWFpbGluZyBsaXN0CmJ1aWxkcm9vdEBidWlsZHJvb3Qub3Jn
Cmh0dHBzOi8vbGlzdHMuYnVpbGRyb290Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2J1aWxkcm9vdAo=
