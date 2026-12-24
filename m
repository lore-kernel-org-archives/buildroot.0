Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DABA606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B5EemifL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VkgsVssc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DFA3380F71;
	Thu, 24 Dec 2026 14:05:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hpSb64uVpa-w; Thu, 24 Dec 2026 14:05:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1C05380DEA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121105;
	b=CbRpIe2mYa+99d1dNzIIkJpw1jma4uJpjhvPBYz4wcULcdOQUOPUTu0Buk00g92AqN3Y
	 4ABp8m5a/mMBXXBEg4HotaM3BzFOILQ3FVq2hMkooQCh6PSqwceAucqOGGuSoOrYi2Wv0
	 0vN0vn6P94csCQ+Upka8Fflr+XDzhWPodpLK2K3IuU4NzyaZ4rBKzrBNlvOzDooWHHBNB
	 FZcQDhz4zZk7+YhWrvpHltZizW5/ST9kkt9VGK/eSiaMbsQDiz42okLLVbSbYlHc0qNSK
	 aCEEbDfMc9kWu509LGcfH79YuXbSTwuXNbkfiyz1Un69HxRSBPvWi0h2fGYcCZ8ZoRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121105;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TAV6JF8xXl5fwWqWEU9E6khUNha436IQWLQP2onLCKw=;
	b=lH9ROFmJgvWMf6irhkk+LV5upj4WvhP/XRLfkIhDSjorL8UvWqW6DvBoS7yK3lka4itk
	 rYAvKINkNa5vK9eCLabcdS+sAPyf9iC6Ha29NHedgSwrxEZlEko+qfDA1hD0mNYCaPQfI
	 fF6K33CemAvkj1kfDqcdQlrQRFtn+kRkUnMSrorY4EzuQDoM7bd3m4LNhs16+FpiFM89y
	 W4vEMnTIHEB4TVLX+joHosyruU98bRG6Ud3YfYkhNbGrzHgR0N1+5RyTq+yYxrD3XN+Dk
	 y2mku+aEhfX36rQTZif2x4dSlcKePMjUZrb/ZhI8EvB7LAS2RvfY2s1Y/F5qkh8xofw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121105;
	bh=TAV6JF8xXl5fwWqWEU9E6khUNha436IQWLQP2onLCKw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B5EemifLgP12D2Y1lWjFVEBbPqmS1QPhtBUj5i76xL06Ka+Gb3qhTVp6qw20lRDRX
	 1/WGpR1C1QBVfvrg5VfsgyNtNly/UbIOzlXCoZDYMPMLWIoK2UR1mHgGdLfoEkVULm
	 Q3oMb4cpSSRb0IjYvW/CDC4N3F7XifQkfedJxSHZZ8BSD70spw7ODqO/wDs1IFuJAt
	 bi4j3hjLkY3ejZaYWCpnWdA+wjMMJZYeAYHrmy4oZDRGw7VkRwLVecsLNRHrvEpj3J
	 kX76OhDyBN4U/Q/w0bZzzTJIJyyzaoxuwQTczTdkmWuqwUgEvpe5gpos+ORZWZho1E
	 fXI6tgHNH7qjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C05380DEA;
	Thu, 24 Dec 2026 14:05:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id D8D2D3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB1CE60833
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AzZYE_2dBniM for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DF6AE606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VkgsVssc
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DF6AE606E5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:58 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjR9xOpJQiOfWgjRAxA8sC; Thu, 24 Dec 2026 15:04:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121096; bh=Px7aHJdbNovjCC0VTvMUuRNyoWoMSlAU1hIwf7EYC6Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=VkgsVsscVS6YfDMA7kufCw5cl0MTMv12LQURsMW73d6rdn9i6Z7MetUQmCaEiCfKw
 Ym8u4m8rGwefTzvMh0pnoHQRaGZhqC4+Pw/sg7BGFFtnOaWiPZwH62Z61GRdxK6slS
 8PzAjTnBRVggzeoSuXN6x7+PW31g+irlPeM6P2E5hE0NUfaEzofZWeU9o5h3Q0/L52
 COaPuYD3rej97jpzWj6q40DA+FcuYOcZ1eiG+pvnVspRma7saLr0+nvEqOQH53BWtG
 DalO2fi/wmhx8bBhgWwtlaqj4QbdfxXK9uBkuXs0hfahUyIf4roi1ZyI/H349q7wtS
 DaXAhcQtw9O/A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261024195406.2164767-1-james.hilliard1@gmail.com>
References: <20261024195406.2164767-1-james.hilliard1@gmail.com>
Message-ID: <179812109672.3799525.2403901451808897301@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJrBeG6XeDhYqkigrjWMYksUfLasjl9+OUCLNn0Gbh88lNjLoQXaF4326oPgqa+9Kdf0TJtBkaSPzGFcWZdVnYgnQqCc9v1U9YnIajdDusKU18XX70Za
 OyEB/pm8ghlpUpWI+DlE/aGO+T2Gog5A3ONcex0nQZyJ7qdQjCWOrw86TPAE4S7BH1BswrXvGUkXsyehwpeB0UDf4NIyduZayhI//Z+kIcTbugPqBG2PU0fM
 LKjYL/raBNAaHJ5X3ZXiTBOasH3m28tsjDe4RUCgCDQ=
Subject: Re: [Buildroot] [PATCH 1/2] package/pkg-python.mk: add uv setup type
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

Hi James,

> +                elif build_backend == 'uv_build':
> +                    self.setup_metadata['method'] = 'uv'

I ran BuildrootPackage.load_pyproject() from the patched scanpypi
against bidict 0.24.1's pyproject.toml and got method uv for uv_build.

> +PKG_PYTHON_UV_DEPENDENCIES = \
> +	$(PKG_PYTHON_PEP517_DEPENDENCIES) \
> +	host-python-uv-build

With the second patch applied, printvars lists host-python-uv-build
alongside host-python-pypa-build and host-python-installer for
python-bidict. The target package built and installed successfully.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
