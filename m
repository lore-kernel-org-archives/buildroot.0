Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D2D606A338
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SxRJUBxd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dMSPjKwa
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4ABCC608F0;
	Tue, 22 Dec 2026 17:45:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FeSs88CWuQks; Tue, 22 Dec 2026 17:45:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AF5DC60A8A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961550;
	b=ITdrl/QCzoXyglJntRP5mHDKWoDNVSmJ+rYOpg9GZqdt9tEvG7dyfp5NWYEO/lnfF7Wr
	 VTpOk57zhjgjg2P+3ev8fH2JZbJkwODVhltp/E6kDVy3i7B5xianOacbxTGIMcTaKEG5R
	 mIJ7JNLL1iog8SnZD2483hajUy/UiWrHuI5fvSkU18/3mMtQ6f8sRWLbIoPhYm8xvSEQM
	 w4TaELqJaTBDWARpRgxr4J2ItiNSrJH4iJupPdBeYGbZ18/NuLFRh4madesJ9ZOyKPIfa
	 VMC3bGmqPo/e6MTPIW46DRdu6/l8YWpOU1n7q90goonXNiswiTy+xIxTcPsHX68z5tg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961550;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Kw/2Ms6EA+TPTl9Uj3b7MGStIrkLDAWaQgJ9Moz4Ut4=;
	b=n+VI7u9RCLSLOfwvI2kL1OubweKilF1lrOFHQZi+J4dPKZWSwN9zVqetv7+fXOFImH7a
	 QQyQU0Pbt7KjMKbMpReYIjtGnvYA451p5pPdost5Gh9qcdep1M6M88TpS1hDirV2VXWs7
	 2vIIb7E3xPsDwgy2PnNvoiqssQoM6OTYqLlUgsO28XU49WDozV+omPr5rOxP5d5kCW+8T
	 bEguFU0ASA54B+uRDiXEzZ1/pK+3VwxROvP4Rd1bsndgq9qmPAY1Ni2KZzo/zdW0POkzG
	 ukwqUERj0amkKRkUEvSIr0A6VtNXe3RoU3Tgo7kVS0H8e10nk3UdpyE6sLTFqMlcCYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961550;
	bh=Kw/2Ms6EA+TPTl9Uj3b7MGStIrkLDAWaQgJ9Moz4Ut4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SxRJUBxdghw7vN2wlSVhTXhR2TIS7z43yp49cByXffSzJbDihWOfApCkoMa0b+tOu
	 2TKI72F9eVsGKdS/796iV9hXqrAp7BZGZtjL1igQcbNvIRwnpUbsrLvRspq+hNwItK
	 cjPlFuHOnQ01wbfu11qs+I3Xqr2X321e+T+alvk+9WdrzKWHuJYNPiOI7VzGAKzYa1
	 zm6B2Buif2eU1ePWe51hc2Usbgvpe7ol4pdPTCVPOOleH8y1BdyQZuazN3Q3UnR8Qg
	 QNIA1IdhmLyK+vRcTcVz4fBoglMEHH32F/P+3T1289JdnJufmTs2GKVz7r2eu4GiXc
	 ukyR+oBtMMBDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF5DC60A8A;
	Tue, 22 Dec 2026 17:45:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 269D4105
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 183C880DF9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S7QtYmvhNnCc for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:45:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03BAB80C77
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dMSPjKwa
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 03BAB80C77
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:45:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3vmxQIdFW4Wdg3vmxeFc1; Tue, 22 Dec 2026 18:45:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961546; bh=B1KvcrQe3Qg+An8XLCx3ew31p5H4ai45cZ9LjhWHQ1A=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=dMSPjKwagwuc64xXHuSOmxVAJ8hq14zzFjTwa8dIu85lAyAVU7FzQU/bpKJh1DV3z
 BmJe1BaI0O0ZbgG585kYN7nPMZs38bpH2Nog9ryJFzHrR4Tj1+MiLECepNX/RuefYI
 cy2YCtz/fcKTBg8EAqomfdCevWVF7pCh4d2JNwqegHXEAnbpqDxO9pye4c06CSyoKQ
 OCIQy+TCBlbFIC1rAdRkWD5G8yfnvzXnqdzjafNJ2C3WPAWUdUOU82IRC1cyAuEcvL
 C4QsqJya8uL5PAmPpqqM9NBnLRHUrUktUjN8GUfQIWb3LjOQsq2x0x5V5T63hQR59J
 z9vxnmnsc4qgQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:45:46 +0100
Message-ID: <179796149641.934420.7219185803175930677@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261027210314.2194629-1-yegorslists@googlemail.com>
References: <20261027210314.2194629-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPKdZFFJoFNCCmFcc5xtAVN3n7LHNd9Vu9uhB4ktSg2FQw28ASlTbbS9RuqgUsQmUmyJ2E62VtgbItlvh3DfEJhFAzJi1WlkfpzJx1QB1z4hThzZ97Hq
 E7ycm93jIyqUJRFhz+OINsf+xNDrzQGqCYwSqDforaJdfqimwOiombTAqVmnob0teO8S8n/tp4H0MM8H6YMvPpLAIXO/Z0nO1eZfUHfx1KWy6tcliDPdy27D
 EeNSSFw4mLOhzMACzG+So9+57YJX+osWpZqkYpAwAOoXJwK4Cgiv97Ip+MwlZfik26cnFZhanGDd+FzCw2WDHA==
Subject: Re: [Buildroot] [PATCH] package/cryptopp: download from GitHub
 releases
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +CRYPTOPP_SITE = https://github.com/weidai11/cryptopp/releases/download/CRYPTOPP_$(subst .,_,$(CRYPTOPP_VERSION))

I downloaded cryptopp890.zip from the CRYPTOPP_8_9_0 GitHub release and
verified that its SHA-512 matches the existing cryptopp.hash. The
release asset preserves the original archive byte for byte.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
