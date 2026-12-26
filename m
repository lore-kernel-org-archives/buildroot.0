Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C44B606A327
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LKkVOzkv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N+vjnA0D
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 56EE180E7C;
	Sat, 26 Dec 2026 14:06:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6BnTQM4HvCj6; Sat, 26 Dec 2026 14:06:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9C0C280E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293970;
	b=MAj8LglTOqa5nPuOdl5OzWPJFMyv0XMlh96hBbXRSorvmoB5cTYam3OpsBcUvD+UUS+y
	 aSNR5/RCBgCWM8HgGVChHPBpEB3C4glZF14RoV++5NSpNBDN5F5DX5YgFhtSKMJqjwhDW
	 cqwqK1ux2nTTz9mnjHaqPpQMvbf7Ajb3X7cV4cmZ892kpEqPcn0Rds9Jpruo2AbZ7WDc7
	 P65x0al5e9WPxesQrSQ1mq1rqDE1qToHgHptDPVQQE9vohZx9cAoJk2E9ul05tQ6Kc1qW
	 4qk45+BqGtE21uodve91OyR298WcYQv/IouIFQ3gPHLJ3IrqtZ7eL+GkOcOsKpj9o9w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Ehjtvg5L9+J6Kjat3MwxcdVbVakT3evJAP8tMw+dGAI=;
	b=NSGp/h9P0ovQfItckfMZu5MlZCIXg3Q4aqHKu3/6HViFGNcYF5OXGKnZ0lhGdnZZBdSL
	 uAZuxy1LD6LcgMjWKp91xCgCuMDPUU8qwdCVhHHfpUa0l3RoY323UwrROKgRpMKSLQvoG
	 EoAZmqP5z+qIPP9d5eh5eLtf/fcpCorOHqBa0YUj6U7zZqZ918lgztif/BSGaS9XBxyTp
	 oNjmX3qOn7zYfmp07jXWB6yTNjIY3D/HAZjfktTFLZSehJDj2djWNsrAO+sWc3fMaWSdI
	 z36sKDxi+QS7xEWUSncz/x8lMDPk0REqzAiumDRWFg0J3gcB69pboIGzxj0VZcwnlJQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293970;
	bh=Ehjtvg5L9+J6Kjat3MwxcdVbVakT3evJAP8tMw+dGAI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=LKkVOzkvQMkobmqD6HUOJbSwHNL4420dYbRcxglx45bsp5PG6dJ75vxxD9Llb8Vg3
	 tzSU+zP8Q5NgJGQ8EIzz76/jToRAevjOfqe4mxb/Bc86HtWtHDzj9EUB5uN9k2YW7B
	 UA6T/ZVcFBtTjNwvvm7hl8GP3ZQnALMIGVps1ogHNO93bEfilWSqZkuE638uIB1hbl
	 kFgL3aFqPFUWSUpsNOF3O0G2ZQgmK437IRDrI2Xg6v1UozApuZqNeQaV09Ofl+ZVaH
	 ksDlQJwAnWnR94BfNxocgZI0jhYQ6Y3kETmi7tpGZRHskgB+prfXHy2bR/l1ruqIGx
	 eI245RdwKormA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9C0C280E1C;
	Sat, 26 Dec 2026 14:06:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id AC8CE1A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9E14660606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hPTup8MdspIK for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:06:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BF77B60602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=N+vjnA0D
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BF77B60602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:06:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSPLx7Wa1ct6mhSPNxIJST; Sat, 26 Dec 2026 15:06:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293965; bh=6RIXin8qSNqezs0amKmfzt1gJlyC5txpDRBPCY8Zo3w=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=N+vjnA0DUBVtvrqy77TU9Gc8884jtolMobZbIP+LCqlubmradFzJy5XQdE88KkGZw
 8mllwFp0qqHy1SgtNN0HkTsrY8y+BWvw0DwBZb7RMYa7o3cb0U3XNPFcFJgJJu8+M0
 8EK6/Y4R7pqz6Hqy5FbKBJYWPHQTbglGcDmgEt6BoeymphbWhoq3SzSyjGXeKnjWHr
 B8EqBrFCRf468fdq8UZTrhrPjyivT0T+4H57hGJP5LzSnmIhsY6gDrxmTpfF+k9bC6
 N7UeIpQjsX0QbytTlrQIdrYG4XV6THb8LYRRI/GQ8BJv/tIOL733QR5V5P8KvL8d2n
 gY4h81YDZrG/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: ckhardin@gmail.com
Cc: buildroot@buildroot.org, gadiyar@ti.com, bb@ti.com, X15000177@gmail.com
In-Reply-To: <20261027235323.1375-1-ckhardin@gmail.com>
References: <20261027235323.1375-1-ckhardin@gmail.com>
Date: Sat, 26 Dec 2026 15:06:05 +0100
Message-ID: <179829396529.3112765.4827132832006130148@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCvkJIY55aH92urIkZ/G+hIBFEgjHCBeKjHFtfasu3YAwBtFV0O/3yvNm4ZILE3koz4yikC69jtrtDX7J5TwVrPAVHos5CgkYqNyuz5r8Sm0uk1sq1ce
 pdAFV+iTGPY4XcQFS3TaxgUIF8ImycN1G65MgZ76VIJTSyvssyUI8dzDKxgmaNCtqVdz7Ah6Zr8WoZTZxmwYRbHtBmHAGg0s6dh3fdF0bsDeunbnzvefMl+J
 5p0A6Actk8cfdBTmXA3ArvVH3J2cpvhaZ1TLDMTKZJPyk/ON6fZtyjZE4V9c2D46XCqpbLNFOxUcuuzGyTNo+aawVOk2di9AItATVUyp6DQ=
Subject: Re: [Buildroot] [PATCH 1/1] configs: add linux needs openssl for
 the ti sitara configurations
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

Hi Charles,

> +BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y

I checked all four defconfigs with per-package directories enabled.
U-Boot already asks for OpenSSL, but Linux has no host-openssl
dependency of its own. Your change adds it in all four cases. Which
kernel option pulled in bio.h in the failing build? That would be useful
in the commit log. I checked the dependency lists only.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
