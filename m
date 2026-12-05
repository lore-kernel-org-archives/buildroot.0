Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385E1606A32F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 12:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eLVgo66d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 12AC3409D9;
	Sat,  5 Dec 2026 12:00:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ASIXgZk95quX; Sat,  5 Dec 2026 12:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4970740A0F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796472019;
	b=gVH89iF9zVO2QaEJAJ77Je4bCePRaYYRU9vNXgc9igJk0nNJDr0gWWMoqewIYlZSfgfF
	 MdxOPGA2AaBlRLY0ktAe2h7LMCzFRnz2HQa8mbO5fsMWcnOWwavyP3+os5iRYysal7U2N
	 uxzU09n20+mCBW8fkilo7BaH7yBXXj9G8z2nxHM73eBcFXS7Aq+ZWdHjlxp0hn2gR17Vo
	 WjlpD+nL8gAq4cOA6SXwF/NYdUieeLTkcShqUYnDhri40SXPlknBqxFQviWUlOKSlVdI5
	 rgosUXS0WhXAdQUzKX50Gi3EO9uiW+50sJu9uVu5QZfIOHIO1NSO1mmUoAPqXiZyruQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796472019;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=iLwE2IBGq0r3BdyEHOauH5/a1PVrv1ZCT311mjb3c1I=;
	b=RDRvXUPETfd/LCYL/QgTLSvU/a/XqIRezbQp7e5pP23qQXTiAKACN1kTjzS6eg22Pfta
	 our19dYdzdNBXkgrI10091uH5GK2N2LVhHKiWdTmuhQ1UJsQTEu0CK3UP6JH+NiMKgafl
	 bButK2MtSP2sKe8LRRQ1X5YWc1Kt/DKx9MZnqSGgrWqAOHRMsgA/l0+JVgNceVu/0pevx
	 a6J0PGDHGgqEi8lRJHz4x2+hjze7X32b8LaOOzgPh9Ev/AUEkGWvhRM6Y69tMslAgtRul
	 vd9BNrFPpfXQuTbVjPw8jiiEG7D/w7jYBBCPNYObebKucu8hR8hL4gD9GMCj9eqNXSQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796472019;
	bh=iLwE2IBGq0r3BdyEHOauH5/a1PVrv1ZCT311mjb3c1I=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eLVgo66druktpv/b/aS6LHUzCUOQaJhuYC8kZhz4ggWHbZLlPObtbK5Wm+68slYXN
	 E1v133EYVDjZe+EH31vUsS2wTT9/GxthKCT8OvzwGFDWFt5Qf7pMB8DEShzPnxJVL7
	 Ax+e2gkLKuiR+Kqq5jH83iHvotkOlY1D2MqWaZXQd0X2DA2I6xq52eqQrjD3MWKMD8
	 yW0iPU1V+vSaUxYoPh9U65H7Lt9XnBeA9s47cLKm+Fvb4zMhq6qqgbzX6LtmBd9J7a
	 34IevxCWj694GsXMsdtOryVR98XFKXegXf3/BQ5WPoHEng8w05/W/X2qbFztPuOK8m
	 D8gtNJCG1hOkw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4970740A0F;
	Sat,  5 Dec 2026 12:00:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 23AD52BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:00:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0A10240072
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iVOejUcSQSnQ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 12:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1A3A74006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A3A74006F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 12:00:14 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 2E0042003DC;
 Sat,  5 Dec 2026 13:00:12 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 13:00:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 13:00:12 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201023954.1875865-1-james.hilliard1@gmail.com>
References: <20261201023954.1875865-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <deddf250b19249e6aeff2a25f3378590@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/python-uv-build: bump to
 version 0.13.10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 03:39, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
