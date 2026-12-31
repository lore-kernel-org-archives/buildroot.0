Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30AFB606A687
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 21:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DZA8BQHp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U14Z25wy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E6D88402D6;
	Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xdcxprLIvT0j; Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 018124034A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798752800;
	b=IpglMhseOWeXdwHGy+SqGMD9pP4/RYZwTN56BlOddXbeXa+aozghqjK+mZV+qTegPq60
	 jMfXCctRYda8l0YnKwxKZQ0+Zi2gT2lKWI4Dssu+UVoC/tmAkhKFoa0YSbc7MCTtodnjt
	 59MElkqijKYez0rVrnsAErkaBO6C48fDNrx1rwYElGacfM2oQ26Ps/T2SYlFlEnVw/oaK
	 0iX72QW2zseyGBezzjZ0qryWJX8KyMHWmptjhX3EYXGxANYoOAebRy4Q30r/c9cwj2Hb8
	 UEwrJVDQqWIDxmFR7u9IK4ua5LSi84RpCIbB6qIHjfFdaS6ORP4k27U5srK13CXiEXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798752800;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Message-Id:MIME-Version:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QOaPWHfT8J+SllK/hgBYpXxWLASTtPnk5VOpb/hMsfg=;
	b=TYM7E3WQh82PlRQCJpYMPG8nRNCEhBbW3/X+4oNc31zYbBXXaPjQYUMdlu5b28wXx2QE
	 QchU2y3bYBM6A9DDS5O3TOah5IxSOcrgyyYN81+xEyCZJrn4KIODdzza0Ba1Gd6+Y7Wse
	 ZWEgMXGwnEMS2ME1Gtx6H7EjIITcpFmEKfb3n0zf1FD/WNBVgybumymnlWI92VKJty9m1
	 Hb/oNKvbYf6wcLZb0pWnf5n6rOgh9FtDBcspjNs1p7fsiFJ7bWJRxZXlsiycBtySTrD+8
	 e5JtMi9pjg3cM7z+iBUKxhVeCwX+GpiH/g+F+2ZZpPjXXo2nM90eIC6BdAmXKu2EalQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798752800;
	bh=QOaPWHfT8J+SllK/hgBYpXxWLASTtPnk5VOpb/hMsfg=;
	h=From:Date:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DZA8BQHpURNlIDLBYISBCXooPkbQtWtDhrhnAnoSuzlJoM79ioEmpXrKquSFdOffw
	 09SrD/7GPLcElp8tb1He1TYcla9P5XSZ8nW0zBVW1FW/aAbcUM4QrmIgN9Cuz0/jPx
	 DrxtWUn67flgxlc4k4mZFF/PaRo0PWgdofb0GNHRqrl2Gq4dvvhk+JF26oFw3xS2fg
	 ueFJpJotdLYBcA+8fOLhWHhvZDhKv/vTtDKGBhPZKVAw8ucSsXscocS+M8qP7HZyMq
	 knplCIxghMpMrBeoCRXGViSlP2uL+xbU/mZYMePwVtQP222Wz/XBZd4K2F54eyMDFk
	 G8vNa4HYwWozQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 018124034A;
	Thu, 31 Dec 2026 21:33:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8B19833E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 70BD38073B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3JGw7TIikrNW for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 21:33:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A53648071B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::632"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::632; helo=mail-pl1-x632.google.com;
 envelope-from=joseph.kogut@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=U14Z25wy
Received: from mail-pl1-x632.google.com (mail-pl1-x632.google.com
 [IPv6:2607:f8b0:4864:20::632])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A53648071B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 21:33:17 +0000 (UTC)
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f8a016f68cso5045905ad.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798752796; x=1799357596; darn=buildroot.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9aGf6xZ0ENTYioWCYH4rOXvYijfGB+GCc+4c5uhSP7A=;
 b=U14Z25wyt0E0KQyTbd2DgOsBB8Xk3csf8hf3Tl94sjxAo5NGCD5skpfno9po4l4h97
 NCRpJuST9dOrdk4snKcq4UOaehlcRHeup2ZFP0WNvQbjzLQe+/pHbiPFYy2BrVX7hbRV
 NjsTPP+uZMtMZavq6PWNpnLD/gBpXVq2xRQGgfwi/oz+TywqKUwyoiOt1K/5VrNOIIbi
 kPZpii0HUVKWXYEnS0xJrgXWeFLO+vTXxvQAXqB4+Q/gTYvio42FviGEzcVqvt3pgn0j
 VEENhB6rKff3hQYAfEFvFUO6I4QWrYfvn8upgc15aa8mbKhaALbNfAtxJ3CXyRk1Y6Ha
 FIsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798752796; x=1799357596;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9aGf6xZ0ENTYioWCYH4rOXvYijfGB+GCc+4c5uhSP7A=;
 b=WrncjUvcMLOVV9noTgImxcbWoyv/ur2VD14jUdGi2LcwnOHs+vJZRATDtIwW9JQ6aD
 dcmson6IJliIP8xtY2wn9q1aw6K5pIx3uEhRoiwnB60vLamqmfFW4LN99E3f4xEDCkcC
 dxVyupzv/zahOduQGZopkXKBh63ss7ukeQtjwmGxlnYGG0/WxdIcmql6ainqKSBdS/UW
 PlOWav+gRg4tMObKRyQzxfSbnS6xPqOnjdVQfGX5WWjZlrUp+h4YHxWY8cM2J13JPLfl
 xTpcLpurtbi4+j+Q9+ZjEY5SAn4G6rSUR31Py8IuovXvcpDws0lvAt+cS0Y5vMAf5KpP
 kH8A==
X-Gm-Message-State: AB4q+uFCXpSKlY6aebbPhRhmFqPQSNGctB4RDmUors5kmhErzLdEe6eR
 SOHUiv59/FrGjR+i3rLBtWnpeHCawTtMF+5YurGSd0f6U/AwmktY5rU0Kbaymart
X-Gm-Gg: AZFdTZcQwVP4uEOrrA2AjdYL8qL7TV9ae7QsmJPxLhbTTU3AZAQpjDwY+siPUik1evs
 ha1ggwkjhPFcdEgHQcMuUT/tmlJ1VmxyGvzCbjXa8lU94ntTBaYgLhkvdv7+EfKk9v2WyzXOZjg
 IVJG4Gftj78u/VJidb68Pw5qhEIT9Xv1WOtvU8/C6wwmefOXzPj3E9MFg4gSOsXWSezmxq5W1Tv
 hBKka5zp39l4M2sbjqDyMwL9jR7J0ahKIduNNlB4z7vqf6jmJa9gJJn11RQWrk1EPgx170fsxUW
 oAi+ttchrDxtAeLfXovl+dRoxZS+LhuJ3q9aG3v2SH1GvQSxj7uIUOPbSFr7za8AJ7Ci4ovjyD7
 4g2MyRD6ZHVzLtBvXhuW7LxJWyhn4E6VaF90zv9Ag07dxr2otHWlgRDC1E4tnVmx4Vk5gf/Yt0W
 twqpAowZ/R605M3MHCIBZ1pv1nL2ZjxZrd1vhMcGLtKznpDIepJE4qqWdxe19zcZPlua59vy+s9
 lk/Niaol9mggEfcGj7ELXHPOrTuhUivdmUNfaUjuqXfHmYfR4ofTayBO45syXQRWI3TvXLPtD7h
 ZQEIkULb4j5wQjk3DZrFRO4MEOSZo3JvVnmsD0ESBDhhZg/G5VdzMe46
X-Received: by 2002:a17:903:948:b0:2f7:2cbc:754b with SMTP id
 d9443c01a7336-2f772383a5dmr243896565ad.57.1798752796471; 
 Thu, 31 Dec 2026 13:33:16 -0800 (PST)
Received: from [10.0.122.127] ([50.47.124.161])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7fcc0bb6esm119288175ad.4.2026.12.31.13.33.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:33:15 -0800 (PST)
From: Joseph Kogut <joseph.kogut@gmail.com>
Date: Thu, 31 Dec 2026 13:33:04 -0800
Message-Id: <20261231-llama-fixes-b10702-v1-0-067c247f92f7@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQ6CMBBEf4Xs2ca2AhV/xXjY1hXWQCFdNCaEf
 7fV45uZNxsIJSaBS7VBojcLzzGDOVQQBow9Kb5nBqtta+zJqHHECdWDPyTKG+20VWfn6qZpbVd
 3CFlcEv367F1vf5aXf1JYy1NZeBRSPmEMQ4nmxD3H44SyUoJ9/wLoWCOXlgAAAA==
X-Change-ID: 20261231-llama-fixes-b10702-87745562949a
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798752795; l=1096;
 i=joseph.kogut@gmail.com; s=20251022; h=from:subject:message-id;
 bh=iyeTLzAqfWKNO6mqFlGDQ94vunbgcblEjmp1gs5qOfM=;
 b=f6mVG9awQtvjHmzBfFucO0flbIn4Dyd8FfvXZDGxcxFrA2dDDv9mYfG7Rr2qcBKPopqRiZbwA
 4xx7cl/R97CBcDPqczdMjT9Pq//qSpDint+avh5Fn03/XdlAZOiWFxi
X-Developer-Key: i=joseph.kogut@gmail.com; a=ed25519;
 pk=pkWqHIjgowoQ51cQZTl6aTwJnXIFThap40f4w8cEsxw=
Subject: [Buildroot] [PATCH 0/4] Build fixes for llama-cpp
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix unexpressed dependencies on shaderc and spirv-headers when building
llama-cpp with vulkan support enabled.

Unconditionally disable llama's built-in caching, which throws a
warning during builds when ccache isn't found, in favor of buildroot's
own cache handling.

Signed-off-by: Joseph Kogut <joseph.kogut@gmail.com>
---
Joseph Kogut (4):
      package/llama-cpp: needs spirv-headers for Vulkan
      package/shaderc: new host package
      package/llama-cpp: needs host-shaderc for Vulkan
      package/llama-cpp: disable ccache autodetection

 DEVELOPERS                         |  1 +
 package/llama-cpp/Config.in        |  7 +++++++
 package/llama-cpp/llama-cpp.mk     |  3 ++-
 package/shaderc/dependencies.cmake |  4 ++++
 package/shaderc/shaderc.hash       |  3 +++
 package/shaderc/shaderc.mk         | 29 +++++++++++++++++++++++++++++
 6 files changed, 46 insertions(+), 1 deletion(-)
---
base-commit: 1aa68ee64876af0b320b5ccb2f27e11f9949cabe
change-id: 20261231-llama-fixes-b10702-87745562949a

Best regards,
--  
Joseph Kogut <joseph.kogut@gmail.com>

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
