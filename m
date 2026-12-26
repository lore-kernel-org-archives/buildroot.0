Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A594606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zkdue8Ar;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Oca3265q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 374A280D48;
	Sat, 26 Dec 2026 14:04:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kVjgcNQsQNPx; Sat, 26 Dec 2026 14:04:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5FC1C80D87
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293879;
	b=qLAgQ7CvishD6v+aiikfcf4ozQMT/QgnuTknAZrgwG/PG7m0q9+5HZ+LfLX1+1x9fDuR
	 1gvGRzRdDHsKF8fRODlXRYUbW+aFUf2aih5iHvidlFET8nzhsbfurBnKCHTzpG+LGd3qI
	 MKInDfypeMwrxXQ0J1ljBXw7a4XAiDC6FnkTDHmaIYOumiyGFnkueD997q40ZAzECg6xc
	 pHVluUIleW7PCDfvaMK7Z1gbB3JpiCf8cunwsmDpYut72mz1MbI3HJ0gDfO8AwQ8X0gZQ
	 tCLuLxKfVrUKpm0lmZydNhlZFU5OPt7ITzEIFEMCMyXn759KKcPru74pFZVfky++baQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293879;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pOc9nff8xfkzhz3Zx4uka0FhHPBtzVnFxjizJ3ONXfQ=;
	b=Kz9C15D3hqLuQglXmbuvTow+gC7cG7KHsQ2iMQNHhs2DEanDWmYyYlWy2Pbq0sZwQk2M
	 x0WX+KkQjdJeNXej2KxoTG0EP+LVIbrzHEs19OB4WsDRs4YSLJRqFHEXW3MdaJwlwnF+6
	 /UyZoB4t6aHWF1fWvBL7G928t1RByQkTdK9tUex/nzQCDJCcMJRkR37wQvDb/I1q7BRb/
	 hcdjHSV6/vQpW+kdAi0sPPZwzBErP3MhjYvpv+AJc0Ia+6LSFTJXa1SnpkaIcoEV0WiQa
	 aeFjzfqPPbSIXiXqtgFjNmKEOUQ5sUoOJbNpiHUrY7jwTWID5j7QNpTqCNVSbs+ll0A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293879;
	bh=pOc9nff8xfkzhz3Zx4uka0FhHPBtzVnFxjizJ3ONXfQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Zkdue8ArgBe1QpuFypMQUJNQOERRVCzlccBxXhz1s3wyeYxpvbkbplBQqA0W88cn/
	 vHIbfPLLriRvgvcv8wptj3GPTX9dnJTdbNfdc/nHOYZoMoGxcmqq4gxAqQjXO/3VVF
	 DbDP+EJLWjj3nZp8Ub3ZXnYrsgeVUv8BCAeXcZ2SgczHp/3zX9GyL0lmBYg0mtO6sj
	 MifsK6KPszRJZHBo8rg03lSSdYmg3lxUEBtpMxi2L1YD+IajiB/zvLNZb5N+Xeke18
	 0EyyGUeEeszMDVxstMOflbKNdkmLuNgOUzcvUQfJ5a8YBrrYknrzBGR2xrgwYWpZ2X
	 f+F5LZVI579/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FC1C80D87;
	Sat, 26 Dec 2026 14:04:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94A591A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 86F1D400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1lrXYit-bbcY for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B0326400BD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Oca3265q
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B0326400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNpx7VrWct6mhSNsxIJ8v; Sat, 26 Dec 2026 15:04:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293872; bh=vcT7sDOk5MgotNc0+LNkGEXeY4EJAJTZ2swueBwGEEU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=Oca3265q8YQ8P9PXFGK41rKCM8SJXrg74NRWNOuRbP8Amn9VcbiXJ75KX9qATi+iS
 6ofT2+aB4ly4smvdKfgXck3D+Tteph9yrKjdEJQ7SSs3TlCZyFuROetGIkf22mPjlK
 qJLXealRsgwEEXEllj/ralteMppfjf+P8Ilyjk8jKWq8cj1TlqHfg2KEaoG6vcTogP
 e4og0gAcZm/Da+WuuxVQjUKYrlutC4wXfrE++KZyJUwUMUXbq/rHeeNRYLuzp0U3rN
 QJQzQCwTQo6sriFO30o4ItPrYu3hCmbdQlzdmppbgV5nePa7IqO1DG0WyOUfiD8wJ2
 J/eQUjDsmHF2Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Perale <thomas.perale@mind.be>
Cc: buildroot@buildroot.org
In-Reply-To: <20261106163355.833305-3-thomas.perale@mind.be>
References: <20261106163355.833305-1-thomas.perale@mind.be>
 <20261106163355.833305-3-thomas.perale@mind.be>
Message-ID: <179829387205.2885404.17516253592142793494@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfARtAAQiwFYyowtuZ6Nb+SS3ssyiVOwZDm35P35oKBcd5WEK99MuU5ujYgJQF1XeW6XXGAGQf+1MxNVhK5nFWNFK5LsrFgjgu7T/vTu0vEbq7uDcSOWj
 u1NUa4sRCZchyQKOJybvYc1yuVNBIQ/kyuuUeB/7ysEJPXaiOVYL87yn33avehSg5puyQP88ixrwgFGGjYpPehn8MqVpJW6V+QtvMKyZznziC3snqWSCVlAC
 Q/RZ+dS1YAti1qYsL4Hy0ROmqmTe8ohZwAaAX5rybp4=
Subject: Re: [Buildroot] [PATCH 3/3] package/mariadb: fix build with
 LibreSSL and GCC14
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> +-  if (!CRYPTO_set_mem_functions(coc_malloc, coc_realloc, coc_free))

I reproduced this building mysys_ssl on master with GCC 16.2 and
LibreSSL 4.3.4. The compiler rejects all three callbacks at
mysys_ssl/openssl.c:79. A reduced test with the same callbacks
passes with the OpenSSL headers.

The backport removes this call entirely. With it, I could build
the 10.11.18 mysys_ssl target with LibreSSL in a client-only build.
I'd mention all three callbacks in the log and drop the prediction
about 10.11.20. The useful removal criterion is whether the next
bump contains fb641b0cd181. I haven't run the server tests.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
