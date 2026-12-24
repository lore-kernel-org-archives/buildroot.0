Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3C3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e93Nj8vJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N76B3zbi
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CAD43608FD;
	Thu, 24 Dec 2026 14:04:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F0fYCz7atO1w; Thu, 24 Dec 2026 14:04:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6A44160833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121041;
	b=poSndF4HT7fWOz1O6Fdteya6LjkzryfI7pM1j0O0QbqC5qfIjAn2UiQRoMVXULSPnABX
	 PoAJ4bOZrMZmbapoM58x1WoxS02gAHIjtQ2Z5IVcuyE4FFsAo0ZySsviP9Lwi2YBqqxr4
	 Kj4UQ/o9o+tMx9yOkx2m2iicSMcbRpWfU63PdIZOKZQDjTVcNRj5zYoWd4QkMuTXsr8ni
	 33qIr5tI+0Gf3EKSjxcgu922Pxjy5DCW+QOQfo8oEgpHOFqvcQcNoN60CT4V2UF19BPFE
	 1uRpFKAgsARgS7s7LjmPs1QFS5LuqgZGIrid32pqQ0xMEcnHwwueXdKmUEo80M6OU1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nz2Vkv2hJ4UdfJHd3YDgyU/OP3uWoET4ioCQFmWIR9c=;
	b=ScuazDMpSfv5/YOWe/U+x7HXp/t5wm1o7BWRO4Bn9CkzqvqFMjc5zmfHJVR0C3kC8pig
	 KxAtcQv6PxMaqrvvw4efcuNAaaMiLWj4e0GCCy0UohUdLXE3Qm4BIW2igje/D4JpPQ3Vn
	 SIVz4o5SLouQ6M5ZkybwPJqY2hIRtosYT/GY2wPKIRed6qLzViauU8HJIfN6AlAiypyAy
	 27DukhBLM596efJk49/71gWHJQwW28i1nfevCrKfyg1x//0NCmm9t/nvBKaxLoVf1GHS3
	 9djXN8kUmYhqMWNssd9OJqOBKNlCs3FTaUkY5A3kKcpFBa0TS3trvbKpd/pHXFivIcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121041;
	bh=nz2Vkv2hJ4UdfJHd3YDgyU/OP3uWoET4ioCQFmWIR9c=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=e93Nj8vJ1u0rnsdV7sC235/P+m71tnxvYrjFWifA1KM5f4l5qARv16P2TCQRjmsUo
	 fwgIGgybLoNdQS619jqGJPFQoZT4dn+HPCZeEFwWF7xJdggl141NBkBiIyc12i+di4
	 OISOSQkLi9//1hMoCHjBSFl4wZPms8pqKp6aYkoHJiCJZcu3+38TlMAyS5Jww5V7NG
	 xTh7H2F0dWPJ+z8fHJCRebaWOYSoiuDQedBmq0cSHtM+ictP8VEtdJATq+2+Is4Spm
	 Q2SEPgIrtS1PQV3vOAn8axZLD1rPq7EZEZjdKa9/EEFqTX3mXNwNpmw/299GiiVEwf
	 NmZLwDCef1GpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6A44160833;
	Thu, 24 Dec 2026 14:04:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 82CDCBEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 73F0B40719
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FqXdDpxUDf2S for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4FBC740689
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=N76B3zbi
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4FBC740689
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:03:53 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQ6xQ44uFTWRgjQ7xAqyE; Thu, 24 Dec 2026 15:03:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121031; bh=RDF1r1XDZTtBY0AeMQYLmbxsQ0iB6lGvWUYj6VsRvW8=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=N76B3zbiPFCRLYB2rm0tjmg7wUJqv7xOZrycfInhwZwJ0ULC1yvSAsR9MlHHZyA4X
 9Rv98IOe1GFbhx3LuEsSdkPGSoK9vmDhZoCNR8cwtOgZ1NvynewEkS3PshRH3oNpRB
 380fxEV/Zi1aCKAKf8kJ5fLe7S6ee9cZi/6RTiP1SwnKaX0euY9Nrl/AHFRZyJz3wm
 C6hyFW69ENX8qGUy5RYtKVSLXeGo0fTz8kpGe2Nv8BKfFU5IxqY3q5qBBoPLXdIQbM
 6w4YlgXHwAMSxnwJzenAiNSuofxufYAAHW/4uIw7klWOzhjWnjF3rp1W1YkQz/SrDO
 sKcGergqE1Otg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241021132634.2435063-2-kory.maincent@bootlin.com>
References: <20241021132634.2435063-1-kory.maincent@bootlin.com>
 <20241021132634.2435063-2-kory.maincent@bootlin.com>
Message-ID: <179812103122.3799525.3562668180041020680@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:03:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOEwrNjc/gC5uRhc4KqZOs0uooNrF3dUULt0iz0zbucTPnGR+CBWvPbhssI4kJQ/xWLKkZ2Iwocj1/qs/5pMyAIkr3i7uWFTJKNi4dxAao15bcIe9bDI
 kRKCO06R7en6drL3MU72Vffa+7kMm0ZYdlQZ4f4H79cl6dwHouS/ZavGEgRXhIiLRpZ+m9+lzd8oUj18hHzH/fN5oK18/n82Cyz/BCD9nAXlg0Be0C83Flej
 9jZcegGajymRkjxGP589aCFKucJI7SuDE+JM1knQ1MA=
Subject: Re: [Buildroot] [PATCH v7 1/3] package/python-intelhex: Add support
 for host package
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

Hi Kory,

> +$(eval $(host-python-package))

I built host-python-intelhex on master and used Buildroot's host Python
to write an IntelHex object to a HEX stream and read it back. The byte
at address 10 survived the round trip.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
