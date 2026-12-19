Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB06B606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:49:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ObBlCHPj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80ADD60669;
	Sat, 19 Dec 2026 14:49:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VOYULpXVh7ki; Sat, 19 Dec 2026 14:49:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B37EE60662
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691795;
	b=LAOgQI2U+CGu7pZTX9GuhjTY0BdAR9Y7e/KqYjDqg/cGV9eOJ1JG2kfZX9tWUZ6R2pCY
	 Cjs3gczr81IfPyyaiTQ6e/0EBvrjXQOL+J7/DGXAA7zqB8z8Sg9EO4NoVmfA6/omuWeml
	 ItpyhNTzz1+EEKOop8VLAq8QqRyVQBuqhFGRpyHIGoZh+EpnRFLTavkXwr3GaBSKyK/1w
	 E5kWAm68fq+NpdicV1XSTtNDAqDB1QGi4rZIDsw10YFFBODs0A/L1mUVBDASNsQ/n9L+X
	 Ri+Os8FgYXO1EFVVm9qYaUhYOmZLYGA4JSDYAEnqhZRe8GTx4YLSROhml/zvTPFH8iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691795;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=IEF4KFbzlW49+iOMPzR9Xh9xjPUzwRvMAwusngOP4cA=;
	b=ivMgbgQ02d+9UOV6DLJaytnYiejspyOPXkj3Kf92jm0fWPIBkuy1nmQSDUbgB/9t4yFV
	 PE8OhmXmHT0Vsuodj7rVvuxGpXnFxb+nj+ngs3/HoZl5Y4kfxM2CbGusV/SZEp4kcXPiK
	 qieSEJ7p6b3C41q6Ka+73Hf9tRL9IfUSY4s31dsHUDU2yQr77etr9wPbK9W/lnidCkrAv
	 1F5xjbi5IWzy0VvLXqiRB4doSKBFi2t81GKPFTL/OO8j6hY1MHErZow0G2tJFWM8MeEVu
	 haZhu9vebbzw5hQNsmko1S8kvxV0bagspJC0XEOM0sy89lvfieXlgnrUU+Y+bRAP4Hw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797691795;
	bh=IEF4KFbzlW49+iOMPzR9Xh9xjPUzwRvMAwusngOP4cA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ObBlCHPjN0L2ylUV0Eh/79xjksWPbUFISSQf1alRXrJ6SvnPkUmBufl9/mT8UxCOY
	 59mKyVttdk4FjUgmpdbzMAm9sDkCp4tSAMv/CKlrj0KlWNpPyNEpGjD6b8hdOEl5s1
	 CkAO5wADd9spBV4CLBPhPq3ziz9wjAxG3VbZHYkf8nmzsFIKSJAhS25G8sbV47gnAC
	 rOeAnvcMlOPIfDSPgS7FYaryJ/Rsqb0ObQgCk1mEYddvtW9je7hXwDSfFDKLQ35tlE
	 7vSVFMrLDXkQyNIRHsxiYSv06l0y7+sIx3UdcHoRcj7n3RsehgDLjksnvP9lNBbuBL
	 OrnthKl7Far5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B37EE60662;
	Sat, 19 Dec 2026 14:49:55 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CE96F3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:49:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0E9B860662
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:49:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5dZp9pkO_ol7 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:49:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6916A60661
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6916A60661
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:49:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id A8D6D2003C1;
 Sat, 19 Dec 2026 15:49:47 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 15:49:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:49:47 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261216201125.2896368-1-james.hilliard1@gmail.com>
References: <20261216201125.2896368-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <0b200eabd72db77a0686c104e6e68c40@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/4] package/python-mcp-types: new package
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 21:11, James Hilliard wrote:
> The MCP Python SDK uses these Pydantic models to represent Model
> Context Protocol messages.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
