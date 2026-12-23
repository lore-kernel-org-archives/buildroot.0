Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115D4606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XfJN6qp6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=C5SCv2Ic
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BEC040BEC;
	Wed, 23 Dec 2026 22:57:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o30o3qCRatir; Wed, 23 Dec 2026 22:57:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7D7F840BFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066647;
	b=Ba/nl9tygEWK8+rUgWVDNbIGHuGpFK19nTpMSvbbVqd4ODOCydOAlPMEKiNX6wGKWOcT
	 CThG4Lk3w9+pO7sox+pslTlfaRJo07pLonbZqDxnMB+iWeemGwA2m5iOyhKWw98o26w5S
	 xGCRlgmCpGrAbE5cYvJbhUi0bWw8Z4hSnk2K9pwS7VoUyGxLnZiZ3rqhyItVFgqQjADCG
	 WfBrmDkulyMwMBU4JFLHKnbmNZYPF3x00Xg47QC0Ii6ixbuwxrRLUnmepZ2hS3ZJpp1C9
	 Ti55SU1+lIc/x7o+eSENWt3fcX6dWm2Hzs2zMrPAXhZCYIQ6KL6019Pez0XXbudctSg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066647;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=cmpdhRp19f3G7IqdxXmsItJADejExJW2seKcUMo47es=;
	b=l73mJacfkCLQesvDniWXuUZfOC2KbCbnRCPUvetnmp1WaKj2rurzTKJOC/by4qC82KPv
	 XX94tb5jkyHzyS/DY/1hpumuisiSif+IBQCRxOGgwUXWU58ChMG8tcy3odRHFHG5H8I9E
	 NcrhMGnZFEuUh2Qgtp60EEuBYmzVgaiIoGTaheruGXUzZAL4bmvnBQ+QHin381fQGt7/Z
	 ofjWmPMcteToTcU880YFBBlKGJ24qUY/q22pU33xJr1BoXT2In3bFHECMo38If7YF7GGg
	 +Qraq53Tx27BiB0s7OJ3FSZMmje/zXWr0HAiDn6cd9+TIr8WTBYrsmwxkD8KWF2OHsA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066647;
	bh=cmpdhRp19f3G7IqdxXmsItJADejExJW2seKcUMo47es=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XfJN6qp6xpc37E1TJIjPOVvMbT4gAtvIlqIIBA2cUzMQOuuNAzli/5PEKFGnK1zsV
	 DembSLjqX6YD79SPmZGWA7rVk5MR+yTK497be48BgamGXEUmOElwCAnjkSTNzIERiO
	 K718wCSkqHmziUC1dzqHLm2C3rJA6m7o9rnsmfR0S8BfvmKqnukrVmI7AkxY1Ng6TX
	 tIA9JrPl4lGsN71RSgXDwqrqutfixXv7qzw8z8yCQbyjQ4B1U2p1bz1Kq9g7+ea8p3
	 IkX8012QAfjC3GWNgyGBGITyRWsRdD7U3oiMYBBvbVDMXUHx/WRIBAr8HZ+1UxDXeR
	 JL0+/7Of4iI2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D7F840BFA;
	Wed, 23 Dec 2026 22:57:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8CEA244E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 79C69608E0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rgxMUvD5rsG2 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 71FEA60608
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=C5SCv2Ic
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 71FEA60608
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVGnxShTqFSE1gVGoxPwU5; Wed, 23 Dec 2026 23:57:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066638; bh=Ykn6VB6GmDn4VF00a0tS2pqMm7yDRgHTJS0FVz7xQA8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=C5SCv2IcJYH4v8BgtUdWJhdp96MWuT9osxYxlkKB1Z/QGKk+CVTOjkR6f2UxWQ9uX
 zGjbS9MGMw33pqTCx7iNH8DPrBAhMgKQkFAMSujHTorRb7tE09PbrvITAJ2R0vQXYI
 vXSQliTHG923H6/mXT8GkQN1Cj6MpjSERTXsrVOQJTDmLztEWZC9qFKHF5sNdkX6BD
 JVcPGYImvoEQGuDmwfr/oXfr07VuxiFyoSr5rs/TKdqpw5XWs+YMKeXfo3uU6kp/3C
 Af4lWbZcw7WSOHB0GVk5vqo60ABsBF329IPpfOcjMmodbcvrwapKuXLBrGclNU3zM3
 5LoUqTFL9c7fw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <a6060ec2ba803f5fb25cf4faf98b1e865fae03e8.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <a6060ec2ba803f5fb25cf4faf98b1e865fae03e8.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806663802.962175.14583085164342754047@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFln1yc8Ow7ehikyx1B3HBoNsdaOl8HkaKRTZbJOxJ9tq5/YptLIjVJ818UrJp+dQpIv/knBB7IIEHlBkk1IQRcQVEA3ckH9y+aej0uJ6Eh3/siIhbLQ
 EdzEjKp08QHpZ4QKUk06mb3tXcftFWIRPS5AYzAkJxcztKt+1dGEnV+7BI+zjn17cGv8zsaqSMG4Yn8/HWKCA5q0m5KEjA7gnhlsnXWJrlszVONvGReZjEVO
 3IQWH2LYihqOabQrPTuZEzrAYfIks3cukXv955dJfsQ=
Subject: Re: [Buildroot] [PATCH 15/29 v2] pakcage/boost: make host variant
 slightly configurable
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

Hi Yann,

> +config BR2_PACKAGE_HOST_BOOST_REGEX
> +	bool

With the simulator selected, both Regex and System are enabled. With
SDCC from later in the series, Graph pulls in Regex and System stays
off. This matches the different host consumers. There is a small typo in
the subject prefix, 'pakcage'.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
