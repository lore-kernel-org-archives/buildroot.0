Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38392606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 07:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CErUp2un;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WpeLt4a6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FC8140D14;
	Thu, 24 Dec 2026 07:42:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9uXADTa24Nub; Thu, 24 Dec 2026 07:42:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 11E3240D44
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798098153;
	b=tUaUR1TFRRTUqGzp1pdrlINmyRPy20Dt3d26Qu+fl8hBX68uO584i7ByFSba3Wo1np56
	 1J+R4jumi5au9f4GHFDN5RZdH5sZh9qDd0LPtSW3+duODryAwQ1+4ZYZ2gpkb/I51+jle
	 4lMHDEffgxMljRGBbHmuU34kuXL+EonXcWXMTRn+YP1eMczIxX9nrAqySdzYf0fWuZ62Q
	 MOJWRN3HrXCKDpvqcqJN/tDLZf6/ZkswTiABRzJB+DObRqGqJSqXsCbcy34co7mih8R9Q
	 VvMRiTdvY8FB7935B8B/YX3juM3nMy+Bs5UrD3X8QF/aIQytMv1S/IV3jLJdYc4oNIQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798098153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=zdRc+zz66fIYN6WgWzxd8UJBsiGaQv6VWzrjxs5RxW4=;
	b=nAk5D/vHqCMEyR3G7nCeuyJ9FXU/B3stiynCDdyLWYwCd7CJLwk+lqi/lCn154ZC32+3
	 i0HLm4ktYcS+s2yV8UBKJ5M9oRW5rCoUqCkyplrKPwgSIlbuVVTqJykeOkW7FiuOH7lq/
	 oAvde0UKgDcqvHBIcGPh8N14UwkoyvsiFKX3WFNEfc9okmEbn94Vhqoq1j7zeNMIE4Os6
	 g8KRdm+SLLhP5PkbudZF3DC5x0jem7GNr2hh8w/dJEXtVs//mof+PsJGQIuG2Qw0OCM3C
	 i8Xl/a1VngcOfm/pf+kxVzJSpPysawrV4SJW2vca0l54h4MqHpDmMC5Y9pV3LGgyKCg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798098153;
	bh=zdRc+zz66fIYN6WgWzxd8UJBsiGaQv6VWzrjxs5RxW4=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CErUp2un/LDkytmt3kbPDnSLsz9fIX4R2GvXsKDSUQDBiUqcVjbXmBj+o3A3/U3ou
	 GS6DHMnfi8hQ3Y07rVXsH0O9bSDcqUt39nJ1J5i5QqpzZoQX9tLCjbX5B7baOiRFcv
	 cW/rGpEDFitluMBWLHLSuqu9qz4Q0HcnfIYHs5DBZBspLOzQMC+aFRX1gYgi682fbz
	 Vw6y6pBSAk1fn2bUy8hTT1JB43eTA4GLataoCLShRe7m+7igqwkfCRpYxxGcq6h2aO
	 dwfiBsH6O8obs3oPCV6hGdC9ExAFx0q7Y8Rt+IH59WIoFelS2GApvzwwWvdqY3ybLA
	 oCVFmEQujLBzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 11E3240D44;
	Thu, 24 Dec 2026 07:42:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0C8D7D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F2EF48096A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XmeZLt_G_YOv for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 07:42:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 19D4D809C2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WpeLt4a6
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 19D4D809C2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 07:42:26 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gdSyxJ2D1iOfWgdSzx6jbm; Thu, 24 Dec 2026 08:42:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798098145; bh=GDFPMemIZz9gaYaEgxaFAN8a7ubTaLOSROTZc92dRvg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WpeLt4a6E3LhRhLwc+Hk6DqnOrU6Us4Pu1itX0upgdYEbkhfQAcw603SMLabYWOjO
 qhc4JEOKy5yCS9dqiRlT/ntiqo9dttAYRfRnIIvwoFLhR5Iru77hzNGRKMgziZr7XK
 L03eQtjSnajUPIx/LEOHAd7qWtTBbkuePPQRm+7eXygAdN8UcZSHKMiWkTXuw6hxXa
 EskAi9HPxa5+2/2Zi3pi/vOBycON4akyMc3Snot2jpboeYNFIjLZI++FKWqy8IH4G/
 vmyC6EQ2+4amD8RyIyH66TT66K9/B7BasluHarWUPSKXAa4Wnm8QdDFA3qIUqc+ekJ
 YG30wuMDO3nPw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Colin Foster <colin.foster@in-advantage.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20240103002810.1055951-4-colin.foster@in-advantage.com>
References: <20240103002810.1055951-1-colin.foster@in-advantage.com>
 <20240103002810.1055951-4-colin.foster@in-advantage.com>
Message-ID: <179809814501.598798.1210171053842216673@benettiengineering.com>
Date: Thu, 24 Dec 2026 08:42:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB6C2uGC0o6i55hdQ9twZgw4p2JDxVKzdYPmpunYOnWmfcMcfCSXbreSrz8ZqTRZlUAF7IHikMBelqj3jRO9wInluAadfcqJ8qY0aoSyySzGxi6CmoZ8
 P8fhmxAzgqn4zSXIhtfwwm4EaD+xLfBMwod+YOTSpStJjpdj8Y1e1nFaiDscyOnXOvWlhFvfncFKu25pKbLCIUoEVyLfYg+aAAyFs7qqOsdOVUcIlkvhLi6w
 C0CFZxz1XFSY6IAltTorKZ9XqUT/5iy7+sall/jlgAwQAlVvVmVQp4W8yOVl4zm+
Subject: Re: [Buildroot] [RFC v2 3/3] support/testing/run-tests: add ability
 to run tests from external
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

Hi Colin,

> +        for overlay_path in overlay_paths.split():
> +            external_testing_path = overlay_path + "/support/testing"
> +            if os.path.exists(external_testing_path):
> +                shutil.copytree(external_testing_path,
> +                                temp_dir.name,

I added one small test to each of two external trees. With BR2_EXTERNAL
set to A:B, --list found only the 854 in-tree tests. With A and B
separated by a space it found 856. support/scripts/br2-external accepts
both separators and infra/basetest.py joins paths with a colon. Please
support that syntax and add a two-tree test.

With dirs_exist_ok=True an external file can silently overwrite another
test at the same relative path. Could you diagnose such collisions
before copying?

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
