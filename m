Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0DF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=njf0JUJ/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WuVjxE3P
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0BE1608BE;
	Sat, 26 Dec 2026 20:07:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p8W-GEYSdHO4; Sat, 26 Dec 2026 20:07:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0CE7660706
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798315660;
	b=oh/gVrCva5IKCbbSXLWNC3mgBxERHzPDfvx0cTh4FYYsAwcW1Xasr6ScruDmNijle8BI
	 YHhf22s2olfcyqfUn5JRkhKEb7RX8GP9yccDaDvxCrN6R3ASgC1qCTKvNSWL+jyYdh/Wp
	 cVOsoZ67uSyNaLw+6sWU/OostOeM+MMKl/L2cvSfHplimIyXjk49rrUZDqprvoTLGeCv6
	 /ibGUS3wsVaqZAdGGt8mLsOS1zaY7+RfTg6Tf8SjRTKy7tEuak2mG/BHgQmE6V6+UFlXJ
	 K7eeaTf0MlJDQs1VoLq7D/5gWrVi7XNyAUxkihEpttV2KfqP/F8H2qm0bQ6O2SGokfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798315660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=152OXEN0W3OmWNZhXDJESytR9jtD6DrDqEzbtRlz5oQ=;
	b=pUfiIdDORaEvlKq5VV39X1V5D8U7SpKvu64ZEm0XX/Sn54Hk29xr8I4nViGiJBsJ2/o1
	 SNaUSkiCeXzy6pltgxSDP8ZRhfWV+YVXdPGH4WJfEYLPG1Cd3coLOWyiyN9mjKLMaV5AN
	 f0KmtF/LKsJVvWFtNO3GLhoSCsWNf/6/yjEbIQP0/CyVCFtNsHoZCc1u2rYD/ywICuGIP
	 Olh1k6TR9WOpPcEmFitp9bDjjmkzf4yrD3mMRoU2WY3j9OWB1tSNATPk2g0cDXY0eaHO/
	 lfDIT0TuMHMXJluZrjuFuA1b0xAvhf47MtU+z2FomfkPMvBMkqoVYPH/rpqAdnboQEA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798315660;
	bh=152OXEN0W3OmWNZhXDJESytR9jtD6DrDqEzbtRlz5oQ=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=njf0JUJ/ZjlLCGUeXDWgOmfnyQIxSkF0uTgYxWuafZBWEX5XUUfLvrqICUvWePzPi
	 HbikT1fKyx//IMdQkvCtXdCZSOg8xE31oR9cOjkhqkI5+CWZf3aFCrg870kGUq/W5i
	 ghCQQo2xM45j2L9I9zycRXerKiPSHkagS+GshEN6n8Pi5hx9iPaQ07QH/BXXOOGVqJ
	 7zGtnsloH24AtPnS/bediqCzHfhaDL6CL/o8OLBaud0hvEmdSNEliMjtLvgoqxOI5A
	 br2dC+Oq+3ATz7KmiqyU2Th2SKAFvl/WgDuNqDYavZfv9AqcGggARPe4swKtEeyXBl
	 kmlqVG6cEAx5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0CE7660706;
	Sat, 26 Dec 2026 20:07:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DAA4843
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BFD274059C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ioTU5onl7TAr for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:07:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D623D405A5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WuVjxE3P
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D623D405A5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:07:34 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hY38xHzV1bYILhY3Axi1C8; Sat, 26 Dec 2026 21:07:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798315652; bh=xzMGxwnmfKdpXkzCpwtuO9WIWTHYL8yrSCVYXNQNA/Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=WuVjxE3PAWI4SJbRzLyjd/e+2iAKkAoIJ0S5RdGEgs8nPurieLQIBKbiT48pI+hiJ
 xfkS6M5eUcMTRdVyNYXqtVourCn0WeZGQaU07KRo2CWh41iFNiQ+27Bm8muS6svBUs
 8Eak+VAmSNy6wzxSPcNIg2g+222fP72sxdqTmeX0bVtr8V/WB0ADZMwLM9B9SykS+n
 Svc6z9yIhQ4tGMWXB/FZSAVDzsuJVHL6EjnYvs8ukbD8d2E6XXejwLLjbfQDfj4vJS
 p6Bf8oTpmmjWzYfhPdSHHkGTAckPh6VcwMI609WV03MNa3BCzBDTi6WOUdL6+Xr5i6
 quhABvHnRHmoA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261127112507.2594905-3-adam.duskett@amarulasolutions.com>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
 <20261127112507.2594905-3-adam.duskett@amarulasolutions.com>
Message-ID: <179831565290.1338684.2573349779664747663@benettiengineering.com>
Date: Sat, 26 Dec 2026 21:07:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGJzXCUlEJ4Fi/ZOHuBwOP+plWHPK5aOp3VqNGqzzZLRaq2htp/VhMuAHXbdyj4IPEfVNmIuHHy35ybp2HWTqjekSf16fB1jyNS/hkR9C/VXEMyJviNz
 SimgXaXvsaSFlBwCldgq+3RushUmBduiYCmfAQSvWsYjT/pXRoyi1o9H8xWa//48qi8RS7N8ZNMqw8+gZuqaeBJPkyz7OVild9W8BbLM3gFWjaSbS87Lr+wT
 QfaMVES56r5NxUuFFqmK22vnesnnMS76MH7GpG61gtm30c+OXDAyYXNjyJqkpwHp
Subject: Re: [Buildroot] [PATCH v2 3/6] package/flutter-packages: bump to
 version f455dfa6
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

Hi Adam,

> +ExecStart=/usr/bin/flutter-pi --release /usr/share/flutter/animations_example/release/

I checked the new pubspec and the expanded install directory in the
AArch64 test configuration. Both use animations_example, so this path
matches.

git apply warned about a blank line at EOF in the new service. I removed
the empty line after KillMode=process and the whitespace check passed.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
