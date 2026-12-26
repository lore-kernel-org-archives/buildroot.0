Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B7E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bb9TVHa2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NCe2QCNq
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A20D060622;
	Sat, 26 Dec 2026 15:43:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HdYb7iJJKADM; Sat, 26 Dec 2026 15:43:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D1B4860607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299823;
	b=QOAxfBaFSxa62hxR3VWyIaGdL9z0p5IOor91omlUmXdfl4FnBvGLpQJDjuEI+2eeIpLY
	 vA3rXOJx5ZPsTo6n8AJJHae3QaVSFfY84JPrY1gB4M/qFEE+J2c5D9R1AXJ0/8pTIfR5S
	 eSaI0iSbrnT6syECQFanUZIpP8loxVg6btayHKmXt7sd+sS5jE83bCqSmZsuV4+49ALzT
	 l1ipcOfFg1KmFP/pq/jd4TsC5kK80gfNbtOMJ4UfloUPyC0grLCmDfWkqvW1VVzAmjfze
	 K8NTKPqSuNu4+/jsy2j/aTRBrhlM0/MXHcuc32MHgIjsPSBD64cZcYDXg2OihvlgE7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YMPgPdjIpB0aUNU/B5NjcIVIcZrX6/3/bFDkkWfJx3g=;
	b=PC/iIPLi8yOynQs3ht95idGjAvZ66S25F5jJvb/aCcthASC/xD2x9ELGYucGQyItCigJ
	 YmejdMrWW8d8TNOV6NTN6uHJbioFZjot8y+XH2QfpH/tpjFZlxl/YJ0MABxi8kg+QsCWr
	 +yuy3m/wKyZykoLnbvxHEG3+/+nhimOV32w6Uqhb4eQFW3tTXA7laiPPUnHCASANN0Zwn
	 2/8WVpSPrZ44+LUfknyNKGbhHChE6qI2rRQk84GGhjJhpy2Y7DxMsRfoXnTkvf/2ktGRj
	 3n6Pf9RpUwrjIRkO+9R7+E16guefjrzLM1st0DEclK9jdsp6CwNmdCVq+7F9I67iK4g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299822;
	bh=YMPgPdjIpB0aUNU/B5NjcIVIcZrX6/3/bFDkkWfJx3g=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bb9TVHa2Yb9S4l3q1qgRKFhGbRhALXD1OZsMSOq9zK8OhYW2HWKrxw8bS4haJZXQ7
	 e8sJIgzgs8Nm9xOzXu5ohNg1Ej0lc5iSOvz7OC9GZL1H9ZRQnh9G4oYeqnyv+0X3Qe
	 2lD7aJCeUSZsAlMc47zkq3btlZTb3LbDzgdG5g+t5zT5J2rk4QIFGXcT3X+eoapepZ
	 Nk/XFYGASRM1/+F4HwYC6AlC6Ln4Dc5lk+cgKkXFY7AhCIGYCGRg7EtW42gH6VUPid
	 LTLUssYY18t0uTWYWtW1w6E2IH2Zk6SrdeMHRRGoXGdYjJn4IK2gkekZvPf8pQoO8R
	 m9565UIIm/1IQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D1B4860607;
	Sat, 26 Dec 2026 15:43:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5623A75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 542FE404F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BEKn4hiFPG6o for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:43:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7BF9440522
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=NCe2QCNq
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7BF9440522
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTvfxG93PbYILhTvixhHvs; Sat, 26 Dec 2026 16:43:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299815; bh=OrK/CUPCxOCE9Bg5Rup6fwxGz+Nmqv/c6N1i7sOJPmA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=NCe2QCNqr7cGHjgXucqXx/KvvBNoywEwz7mScB1BlZMmvu5fx9v4Uwmx7kYvpNRdJ
 yvfzPdVQjOJnWJMUsYUFF6LZWzeYLjGPtADn648eUHbfb1+FOyKmDS6v3q6EyFP1j5
 Q4bdqtHLbJlD6yc+5HXW+ZFM+kgyFQfVOPTLRLPUGecvLH8zA0HIOh9q0/L+XrFjds
 ekp5b5jTSIVaDtrFSplISu5Wq3KGnJfLIJdbbyvp1gvAOuPZ4KR1Tu5wFDTuLvtdsG
 BptNnk8Zc5Mwvl9ruOh4g8iJjZxDGrSKc5n2p/ycuDU5/EXSE78OjFT2J62iD6QwOW
 6yCyNGrkKvzTw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: cp0613@linux.alibaba.com
Cc: buildroot@buildroot.org, ju.o@free.fr
In-Reply-To: <20261107170309.1045-1-cp0613@linux.alibaba.com>
References: <20261107170309.1045-1-cp0613@linux.alibaba.com>
Date: Sat, 26 Dec 2026 16:43:34 +0100
Message-ID: <179829981496.3125045.15844518767344045775@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIJ+vOKIFNU5mQdOf8OiAN4IIzhLROE4hDHCmrXcI9q3XryUn75Lxa501d8IIwIsUguRUsXwIzfRKQHGmIsBkkLkngLIrE11kkveDMsUmSNh5tB3gmu/
 qbJSmr0wNYxMSOgGvV3KlBdy7h/9XhWMvXy7imgqQh3S1GBpeVd8tcd3toefl3Rrof68doB7bLZxtNyPfPfNf8mgWZs2oHkW7vIuvcCMo0EgNbLPbCEnfdmZ
 pJ8CxAQn7YnUiGqe3BEOptZvJ/fpxeiYKLj6t8tnefpBVtNxdTc4Rw+7SNdksno+
Subject: Re: [Buildroot] [PATCH] package/ndctl: Needs toolchain w/ glibc or
 musl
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

Hi Chen Pei,

> +	depends on !BR2_TOOLCHAIN_USES_UCLIBC

I reproduced the bswap_16 collision with glibc too by including
byteswap.h before ccan/endian/endian.h. Defining HAVE_BYTESWAP_H and
HAVE_BSWAP_64 made the same test pass for all three widths. Could we
probe for those interfaces in ndctl's build instead of excluding every
uClibc toolchain?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
