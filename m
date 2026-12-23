Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C695F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZRbAUw7J;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EoFsH+xI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 85F2140C05;
	Wed, 23 Dec 2026 22:57:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A-SCLELxkyfo; Wed, 23 Dec 2026 22:57:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 57C6840BFC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066667;
	b=FWmUX8ItCPNQlZs5sveFVJzSntz7gFlvYRUkntb0queCf5ePWqr8/7GEMEruQqmltETH
	 2byRbwWX78gOa9WNrBtHoBLVQJogTRplbGwj5tlhx6QJV/YRBjooKxZSQp4B3k9CzfI9Y
	 mQg8ouTw2vbZAApmAABOEZfbvM+w68RdJt7nlRfWi/sQvooYZtbhB32z0qzc17m1CbYvD
	 CdhGq25AKK5f3EhIaSBD+eNtnhoRPm9sg0nK6URyo09xwMGAmrgXG7Lp81nox68z971G0
	 jRQjaQZ5m/RkDkkl2Tf2FRO88yErR4PNR90aeNeDsYn9rZsrEDjK6yBMPdDE30iiX0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066667;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5DnfiRzsuTAItbhZ0u1a5r6eoE71DBs2rpAsSlSumbU=;
	b=srT/BERGG2NSKegmsbYvOWl8UGQ2+AxlKGwEk+8ULKH0d3CrSoNGCJ3C18TzPL/J8tUf
	 Gx0XGpLyiK37vtzcmryOCaQKlvhkp1wtmP8wyd8FzSju5Xg3F59MLRZS74hfMByB8B4Ex
	 hvIDF00blZRoYjaNh3ul/goAl3KX4j69Vx80TUE6T27aWTVE/GP5U5oCLJR/2MB1ptJEb
	 psDcJ13v3C5u+GCoIo71QzjZmdHfCPgPEKBtQyB3uM/FzypGZSLMcMcIUEPgjdh1ihsQI
	 OY2H9TV13PlLqk4CWeWLbqdNy8T/hfhU8dfgsHAimUZOv/EFe3OrgYSsmkyG4rYpkkg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066667;
	bh=5DnfiRzsuTAItbhZ0u1a5r6eoE71DBs2rpAsSlSumbU=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZRbAUw7JYSyosyXWnusp/rZgLiyBcsr1JAS9ofcpxFjDFNqEvXl1/31sR1eVsJS9U
	 Phq5NQT4PKeA62IrJ24X3UiVm6jPG4+wKg67T8BU838I/PsjQGxamXZHBb/2jS4u/3
	 uPqSf34Yun9Fdd2EwxXkctevGN8bzuBDuKa/66G/+kut8w/eghibiWAtHFbNN4UdmJ
	 njkpm++wizNuSpvQrLGHorChT8Br2OomYnjHtWf6Xm0C+J4H7nmBBBhqD4yeal3KJ0
	 1Zh0Nk9Vcqu0PpIcBcl5QektMWDuzNPGxzkjRCTQL8TygkZq/GtrWQhK0aXlA41DCv
	 3ZhZfLwpOo3uw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57C6840BFC;
	Wed, 23 Dec 2026 22:57:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F5612A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9087A80E86
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xbcAkcrm04o5 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:57:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B416E80E0F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EoFsH+xI
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B416E80E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:57:41 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVH8xShaXFSE1gVH9xPwXG; Wed, 23 Dec 2026 23:57:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066659; bh=GCqvU8AshCjEq3ctdVOsn5J5pxPM/Htcfcoh/00mybU=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=EoFsH+xIFTXfTZccInHA6vKCy71gUeXQLW3Mvovaepf/EMfHQOhUj0gIljGw7SL3e
 0hNXxpeUK/EfDywf4L3hFoSbs4qGaKabKVkpN9GfMnhyR2cNI8lsrf4yRiUrlwBVm0
 EttCtYCRmh1jDHxqDolFXuxt6kHO77tbmfkTkJtFKaflWPZUoC/6HobKh3AbsU9KgK
 BcF+IDhavhFWf/IRJEN1wuWZaB4jqE8UIvgbDUItn7u1srBwCLdQqxScnUVIKZHabE
 f62tHY9zFgABcDj7ppI2gn34n9eBXLWRwD8uYwzdSGiwy5Ta17Hur+zk3ffxvZMY1n
 OkoSohYj/Z7wA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <d30c3b1c6f4ea26432879b4495ebce8e62c3031d.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <d30c3b1c6f4ea26432879b4495ebce8e62c3031d.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806665963.962175.11676379269626132617@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:57:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEybUYgVxw9AwWz61oLOiia+OffxhH0siw8UYyR4fiEPavLFxUHyIKmYTWn9CK2wasYVWMvFtZN41bb4IDXgtJqo+WNiAdZEA6ygI/Q8SUdmRHTNYUnI
 cchAKmgD8LrNANKi5AYPHUAsUitp+pIh3wEb5mTbo1JQeycT5w7+Up0ZLv/7H2ueQaGkvpgyO6TJPmFf+lWBOaY0rkCqrxPk0OcF+0h7pGvWre42th9nTkqY
 huryqYpu4h0YFqldf78GSei0LeHJg2DwrFziA/QZ9DE=
Subject: Re: [Buildroot] [PATCH 20/29 v2] package/boost: check that known
 libs match Boost's list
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

Hi Yann,

> +BOOST_PRE_CONFIGURE_HOOKS += BOOST_CHECK_LIBS

The first Boost 1.83.0 build with Graph enabled passed. Running make
boost-reconfigure then reported missing libraries, including atomic and
chrono. The previous project-config.jam restricts the list to graph,
headers and regex. Please obtain the complete library list independently
of that file and test a second configure without cleaning.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
