Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC539606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YbpeVJm2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=I2xEwbP8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB8BD810DE;
	Wed, 23 Dec 2026 22:59:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B3q1Ahcg9oLP; Wed, 23 Dec 2026 22:59:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DCBEC81094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066751;
	b=jtpMTbRvHxv2p/lKIRwGhzjwiqeaxLG+xxue/+7JqosLH9CNYi5SSZ8RpzX9i+3grkVH
	 dP3pNyJGsBa9RqARpsUgHtiInQPOW622iVZhPA0Vj8dNYnQunHViD2GfRXtNffXBqIOV/
	 FostkD09D+mHIgQbnIh05xOY+EZ3c1smePcnH35AoCPRzeUH3n9cSj2Dicenumq1C2fdM
	 mtqaYcCT1gPJNDfKR/Db61zntQ0EXW++dpSvYWTnzNSoNzYqlIQZ3FIZUMufrOFTpLlEf
	 9bcGSKxocgYF1BnLW2rQ8Zh2m3F7NOXgxpGxsbcnQBUghIoYR8daTAN/aT8FuUYcSWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066751;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EBxyVgWHHHrRlbJAhji0Pif4f1CeqSmGGfpGyx09V1U=;
	b=c409cd5o2x36GaSWKc3PAbvncIb60z4HdBYZ/p0aN4Dsjr3uS8rNeo9JEQ394I95YK7j
	 wtWTnaFY+hLKoIGwvYvcf6or6Zez2n6n71d+Zvgd7P/e45YUCIBJ7fxp/5okFvmGPQLSu
	 jnMk+I/9QFrv7oZn64jKdENghyzENNK4CIcNcSVRhqjB7DcXIC3Wy0Oc1IhBR21G5KM7K
	 2jHMZKh4P/D6BLngSWY3i71o5pPP6IUpXabE9rC3gSu0/k6PYC8ImAyOCfSgw5EVS4CzR
	 NwNcftv5LYi4PENA6DQk4VNdNkE37EKXNA78d1i7kMYrNDtb03Dv8t4nuG29aOpqyJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066751;
	bh=EBxyVgWHHHrRlbJAhji0Pif4f1CeqSmGGfpGyx09V1U=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YbpeVJm2ak4aXrXa+DoGUwsHZ/iKaUa0+Q7zxvFCN6PM2YR/Z5Rwc+3WFFdw+ZFcS
	 pxQTOhHgbXrXkSKsGaQ7AHwlDW8Fpi4NyVfdA4AHSoyf+j9YOUpCYF+9EJq/obRTeX
	 HI5X+xxto0bAdFI28AIhssFuOd+dc2G+jN0HNBvOYece++o4YlbTfOfx5skuVMC0Z1
	 aLhG8JWW3rCGRVVJm6Fl3CTloQdrIQMb7Lf/or929HYR3+OrBcT9H3CLwWfVyXwGYC
	 qSs8x6yTimUU8xQX4gcjANN6Hr+p5xkZpdCVEUWM3uHCZqR8F7Zc1/zdl66N6T+kHL
	 n0yUvnOPXCZxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCBEC81094;
	Wed, 23 Dec 2026 22:59:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E7BA2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4400A606F3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LNsIu1McG7RO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 41D4F606A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=I2xEwbP8
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 41D4F606A9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:06 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIXxSi0TFSE1gVIXxPwmS; Wed, 23 Dec 2026 23:59:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066745; bh=vD4BuedBxVAVitDl0PO700zo+PXQXjD7D/w3pBhbAhU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=I2xEwbP8azPO61IloraXVu90s0j14gmub3b4v2mZkjAvFlXwDvvfV9LbNCnLSLFqW
 4ddkKicZ3Qk2RXG2etdAN6YZRpQRqoiZiMk42mpxJMA3mtc3Gvv7kV7h4o5dffulo8
 EBplk5+RNjyKyVDR2T/9YxuJvBae75NQ6XDGjwFGUQsS3ivxpn8zhsosTOGwShEbEX
 T926fI+CAxuIHlp9eG9i7uTtbRXaLu9RGqU7m3XTOsxsYONV9dHUVR4vcM7ZS/Nz9D
 tLy+r0V8uh5CqbMet4V/Ij/zHZIJ15td1WNmqAHvGWGB5Qn9EKipZsQJIn4BeWwSUv
 JhegHucEJKMoA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: =?utf-8?q?Micka=C3=ABl?= Tansorier <mickael.tansorier@smile.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20250422141943.51161-5-mickael.tansorier@smile.fr>
References: <20250422141943.51161-1-mickael.tansorier@smile.fr>
 <20250422141943.51161-5-mickael.tansorier@smile.fr>
Message-ID: <179806674592.962175.7693401832438987590@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPUob10JFA2z/vRz8nRnCxeVlt99ezGQDjQnQV8RbSUBJrYBJWNOz6y5DbCUNBkwpwsFwm0cuJ0H0PwkCL8fKZwvadeqTyK0/NjHcH/7Ebb2GsXloJzH
 vdxd9giE1W5Vksc5A/K42rvh/3UxEUp5IVvQg0tyrF0qUT1x9UXYxATyXbxboJFXvoAuNZ5oeJdFXaep9zLnf4e8USmlpRF313WUyfV97nOM28hBjDGVoTTD
 2wN1+FWlsPMSO8aTxMqel9IGsXCIXY5J/yixdxYSDuo=
Subject: Re: [Buildroot] [PATCH 5/5] package/mineclonia: bump to version
 0.113.0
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

SGkgTWlja2HDq2wsCgo+ICtNSU5FQ0xPTklBX1ZFUlNJT04gPSAwLjExMy4wCgpXaXRoIHRoZSBm
dWxsIHNlcmllcyBJIGdldCBhbm90aGVyIFNIQS0yNTYgbWlzbWF0Y2ggZm9yIDAuMTEzLjAudGFy
Lmd6LgpUaGUgZXhwZWN0ZWQgZGlnZXN0IHN0YXJ0cyB3aXRoIDQ3ZGM1N2E1NDg3YSBhbmQgSSBn
b3QKZGFjZDFjZDU0MTcxOTc1YTM1ZGM4NWViN2M0NzZiZWQ1OWZjMjZjNWQzZmJiNzg1YTFhZTQ5
MTNhOWI5YTJlZC4gUGxlYXNlCmNoZWNrIHRoZSBzb3VyY2UgYW5kIGNvbnNpZGVyIHBpbm5pbmcg
dGhlIHZlcmlmaWVkIHJldmlzaW9uIGluIHRoZQppbml0aWFsIE1pbmVjbG9uaWEgcGF0Y2guCgpC
ZXN0IHJlZ2FyZHMKR2l1bGlvCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fCmJ1aWxkcm9vdCBtYWlsaW5nIGxpc3QKYnVpbGRyb290QGJ1aWxkcm9vdC5vcmcK
aHR0cHM6Ly9saXN0cy5idWlsZHJvb3Qub3JnL21haWxtYW4vbGlzdGluZm8vYnVpbGRyb290Cg==
