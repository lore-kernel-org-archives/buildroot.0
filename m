Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67785606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JtUChhza;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nb1Go1Ch
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 28F5860690;
	Sat, 26 Dec 2026 20:06:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ITSR5OEpbh06; Sat, 26 Dec 2026 20:06:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0EC7D60684
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315612;
	b=EdlcMQmWWh530kjITYUUH5w+tRcvJALKSgeEooDBvTM9ZtuoBGFwNIhqgnelUpWmO4/B
	 y/BHogAy7wTRHRa/xwHmWbYaVgm1OrZJCMkVMTptgvpTomTkhi5XdrZWRj6GrJ+qSTIDc
	 9VGoAvloPUeHykZdmbQg4ttq0UN+ZNRjQ8zQX+VmdqXyKSznmmpHBJiTXEb7YfhRcSfiU
	 yN9twdvLedqMeRU6mT4M2b1PokiPHWcohl8dpOFelGKyskRU0VsXYqIlFXzuYOD0SBONU
	 ZbfAmXWtqYti5BESRLXz0SkVgoOMZ//jcEUArl5WYbQ/RnioVSbKbRlfdeLMiTcaJ8w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315612;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	b=Cgip+/tCZ+LeOVyMpJ4fMgOdAjCOTz/UURpnn46AqUshd7zd7CMR7EuWztHiZQAbqgha
	 jM6fmLnw2Jp+3Cf/9yYQ6KVHAtut0Qp21crPqdbugwXssa81m32VtDM+7B/xQ4h6AbhlK
	 6+iu5BrpTdk9MLwnx93/oKwwBmpVwl+nOQYzMyYdzW9HA3/cAbl4TJ5pgzo5rZrEqg1qE
	 kZEMGT6uPoFzyP7z61Wz9Eom3fD+BMnfaW1OtoIlApkjNpVTnpfxUUGoE9byv37XAMKIo
	 ljdSK03aDwEUWficVRm/RZ4R52cM3ycgrI4GjMK2E//9dGH8Q3Iq2i4J+zobURl+O6w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nb1Go1Ch;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315612;
	bh=1d0o89ZacbABdYQQBucGfl5iAo3L3wAE+jOwwDvjmow=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JtUChhzavDdJ96uu/n9a8OX21VVVl4g5jBTG3nFXvcu800Z+KpAaj8h9Cun9mSsct
	 rV4swsnsEbiN3tpGL36Jhf5qhLodZSYpzjrNaTxMVk5x9zGLfaBlw9qF2ad2FFsIhi
	 lWyz4XmE1xVjSFfjtygxIq6sms7eHl1YaLpFISa/30SXhuC/NeF8UxjNetch7IW6v5
	 U2qV8WpIPa7JQMcxVE+Yhzluaz2Z17cOVZrIy/RH+B1BBny9xAaIi4v0Q/+mct5SFI
	 iimxycaGnaZcz5q5vIFN0pGXV4i4zEoXmce5I/Ng14WpPPHypL4lTKB/w5/LaoIGO0
	 tJz1d6+cmXDUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0EC7D60684;
	Sat, 26 Dec 2026 20:06:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 31DBD712
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2E96560684
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vKbu4fLukO8J for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:06:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3083460600
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nb1Go1Ch
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3083460600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:06:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY2NxHzDNbYILhY2Qxi17b; Sat, 26 Dec 2026 21:06:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315606; bh=X5MtYRGRJwTLmLRjy5MJFTeRWjcT/RN5GcbVAu+dtCk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=nb1Go1ChwEjZQCvGKoVqW2PmiWvTJF4SUrbCVDi+r+vFNmc4C0f3nyIHTaVo7sZ2H
 kqdqYgsZonDb+rbjtOBXiNJKuCSSjwzxDE9IumQp7C+Mh7A94Ii6UuBf/DntxuuUS2
 62c5xnezH7k3H1kTjrq8+qgC4lzsqSNNoOwa2Q/BjFtuJis2vvgaV/L1kF+rq6U8Xa
 LsbPlVCKqfe/W1Feml0QtzVWQl9pSZO/P4vi4eU4KVWatBp5iYwfEXnI8vc0PL5FkW
 9qMqkk7zodR2fb+Ihlf+EMBPuYgxgtPnt+BordjwMnV6vlwo4c7kR9HkIQgPrGCrv5
 /SXao9NUDiA6A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261123221427.4028223-1-angelo.compagnucci@gmail.com>
References: <aqAyY__D1LhpPHDs@waldemar-brodkorb.de>
 <20261123221427.4028223-1-angelo.compagnucci@gmail.com>
Message-ID: <179831560603.1338684.7802353357794855782@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:06:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGJDS/6CZTUZ9ZgjIGXdhwrbOtzK24+Nu5XcFMO0l74tXoHkpBvl+/gP4mxuQ3IV73CPT08lm19qiBqGU+9O8yQvdYm6puBd5q7dg/OQlK5nBFZ6zoQ5
 IoL576p5nUDIPQVhcpG2lMB7W0VJFRQfTeBsXaO6Jmg00KV0l88d0Z079JvMC1bavad4u6cSsMdTGNEfXbmWV4Vcmineadlsorhoa/OPKyHRXtXkT3mEXR70
 cBYYLlQ03+oxrRyfyZ68Tc9EZQqbIhjaj9fb5QPL6/iTsnVCr6Le3rROOidYMBpH
Subject: Re: [Buildroot] [PATCH v2] package/nginx: fix sparc compile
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
