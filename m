Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 310E0606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bivyqCC7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PozOimia
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0956040B57;
	Thu, 24 Dec 2026 14:04:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pBuU1z8tKWe2; Thu, 24 Dec 2026 14:04:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2D7AE40A22
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121082;
	b=oR9Ii3Pq6dR6CoSJmxPlSsHluP9JHJ4GFe9MbCh7fdorMR5kh4Q66Tjcc4a7B8NSHRp8
	 +rnOviiXftMCVVmxLeHUHd3Tcog9jWDbhUjzpUcbMBL5nNv+3iHDt31CGH/dXV47hS5ZF
	 TJukY7/9n+TaUv2r4HG2atCZofn+CmHi0mbv3dNo53v+zTWg+LjPdVsQtasAWTm0l9SnP
	 pDnA3DVpfnuUCDKCrLMxQdkuZ5bsswSnmLnebKFdLqIERAVfQRUv8DAtTSrhwWfRbj4EN
	 TepPVMpq1iqmIoQMtUlxBHgxuKxAL6D8SlxXIHN/GAzez3Z8eALd2Ys5NE+PqEgDoAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121082;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yO2IIntuMS5/WQD6u70U7V6szwRf4d1k/Mcld9NiIiI=;
	b=obWpq1q0BKAyS7fnUHwvTyjMFFrM1zCDfooVbYyQAX5QtZ/4fFhoukSdnKYx+y7KzWhA
	 ZUEoSF8QIoJzBfP4CTGpCzsMfANVX5hPqNDsMAoWdTr56Nrpuvn5FjhNFJOsZAiW1wJ9q
	 cyjuMEblqOQM/Thv8zDnRzMu5Hbsj/OAfWwUUyObddhiH+btHXO6qZLzDgKOc+cnScDrv
	 6qj8l1LJ9z8hF3LwkEP5bN0SPr0zldaXhgugmogCTa+i8RjVab2EeCNGuStnPRTVT9LA8
	 pWrhu2LcQg+S+KbgrsbFGd6knE1AwSYaoxSrjhp3m+vPWby9Gs2n5xoqK0uGJqd14rg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121082;
	bh=yO2IIntuMS5/WQD6u70U7V6szwRf4d1k/Mcld9NiIiI=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bivyqCC7qXJRI36+2o0gge1c3N0Ku4hIPAEZ6iXBQOm1fYI+15OopVuFO19T5gRMU
	 kYTORHiot2Lyu+tNzw/dOaGFDzm40PDEP7GE8dX5d0CN+JXhiC4hIFBuJu5xINcB9D
	 ET615KNuNgEpbhMN/3JQlu76ty/7XeJKJZr2SeyqiFqYPQtPSo2UdiJ4+h4mFP7RwK
	 Ge8suqf6zCELjKqTF2iJs7oDCjBY4Hal5SSAj66uZnmepiLXLeo90m9tApGJoQM1fA
	 iFvPpX+7oVLh532SW/rn/fvqwCEOmH+jUgn+wfcAE/IIkfEsVqb5k3+3AplLWz6fCV
	 NG3IJOE73KqAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D7AE40A22;
	Thu, 24 Dec 2026 14:04:42 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DB8F3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9BDB560850
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VBOXhMpm-O6V for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C29F5606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=PozOimia
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C29F5606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:35 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQnxOoxciOfWgjQpxA8gh; Thu, 24 Dec 2026 15:04:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121075; bh=kyMobLFxzat9DS9LHtvjyOyD4hEatV0QZcin9iEnfTs=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=PozOimiaU4wdiIcEdCiz9CFuVIQtjWfX6ikzI+o+VcPz69y+ECfDTgx9Y3PtorAn6
 sKdCCgkhyNyC+pxh4nl8gv1rI5hgBp7pbbshVFC9/v/VFV8CMEbXMFY8yOlElX++aZ
 uAwU4gTGSQrf8fXVH38ZEj5ER3pMzmpKq2iF4nVW/hH3P43LEBtdIHInWI1ZTAaj+p
 Etna2FTG/fqSfi369SGJAcXm016Ut0CsGpEK4dfb2WIP9e+PbplrMKr4X2OUlUfqUP
 lYX6ie6iWEF6DTnQvXUlOJd8KRU/gqiY/FxQIqzmAiLhBnAyIqBTDE4mi2ep7GB1Ni
 FEUXr2y0q2I/Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org
In-Reply-To: <20261024140803.1467342-1-fiona.klute@gmx.de>
References: <20261024140803.1467342-1-fiona.klute@gmx.de>
Message-ID: <179812107545.3799525.6860928795245219366@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJk8q9HCSnVJ5MSYkn+vZ53mrgUTLDqwkEgjufuqA1zEdkLIchDs94qKgZGXtfVZSuXXN//xeKWtC/h42l/OkqNMi0sWxAqeox6cc3BZl8UnvYVLjTy4
 v9QqmavmVXelEcii1I9wBQ4DnxkUgX4bX6QgoXFtrNIu8GK1fcyo0ZeBHZV/mZL4a7wk5AaDncVS02PTcs4o7xZ3prmb8/sRNjvwEz494ndbcUVs2LXXLrrR
 QdS5cHAqNQLm3hqR0kLX9YTVD2NyadNYbadecriEnAQ=
Subject: Re: [Buildroot] [PATCH 1/1] package/python-brotli: build against
 package/brotli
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

Hi Fiona,

> +	USE_SYSTEM_BROTLI=1

I built python-brotli with the Bootlin x86-64 glibc toolchain. Both
packages are at 1.2.1 on master. readelf -d on the installed _brotli
extension shows libbrotlicommon.so.1, libbrotlienc.so.1 and
libbrotlidec.so.1 in DT_NEEDED.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
