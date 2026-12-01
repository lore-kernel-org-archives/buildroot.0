Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2FA606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 22:25:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X9QTkkjW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD8D881115;
	Tue,  1 Dec 2026 22:25:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SxlB_wbhSplP; Tue,  1 Dec 2026 22:25:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F146281EAE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796163947;
	b=S9zOXsQWedmsDvyODkUR2gdvYYTehBJRzW4NIEkoafBXwT4AW+NeIINVFZ8pmqxyh9O1
	 jucTuAvs5EDnAs/TrdWStd5VWVV4q9YhyB7MWEmuZSQnUmK6jHx8H9R2lxal8QXyh9Ehd
	 p1BjdgtnSBjYw9r25p8Y+tC9XPM/GCowcqdoI2Qtj+HXbtk94wjNCRGIG2gxmh+8T+Xe6
	 3owwU9bbrDGlU7yMa39ETcjAPHTA/h8Fs9I+SofSxUSWG6htmzLdzxrkk4HPQcUJSYcMb
	 qGGH+WSTQIEDhn0+et6YCtn+1kgsuTgSjsgfhCR1UO/dOAvbMwpc+RMkKp8Z61oK4Yg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796163947;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=2AvhDkgLgZs7NykjNUMy6AHRi8SndIta2rP+Wy37hyQ=;
	b=XTlgV+BDR4O5ZgWNAXZGAg/jRYl/zjrs0kOWTifrospKEvpDdOmaUgXNpBqp4pooPGke
	 jle57CBsKWA6bFVP8vRpxxQXb9zbQeX5AzE1ev0+P2MsDpchFdYbYUNSl3bujUFIdRRZI
	 zJT4HRnFvR4j9Rtau91TiTqzh5l1HrFbMgzYSdaZmO7CLuvTb9m2JkV0Q16WYgOhbXw0P
	 aAS/d2oRpUdGaFP0TimPWPppDFdzReWfpY2CsTX4ZNh7wu/vVv5mRUWxFMNlirrH5Dd/C
	 2hX7fz56Sbuuu8wjN/B7rRWQSKLQ3jTIC3nv79wdWXyEFHPkJXCUqIQY0Qs0LyF4NiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796163947;
	bh=2AvhDkgLgZs7NykjNUMy6AHRi8SndIta2rP+Wy37hyQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=X9QTkkjWApAG2k79pXdwdCcw7MtHB7LpjuX8R5uj4j7FCUSB39PXfqRrbkyRi/JAK
	 ua1BnNagpsnoXKE4cGEftyuEW0f+7Ke2OdwwPACnIAwFbza3Djd50zyNm/BqF23lWt
	 ZE+Hfpa2pKENVPDJ4OgTKDakxtDl+I49SaXgV/Z6nAu1R2X6Q+nhHut7iF0S7dLRhO
	 n6Y9epEGgiIDGvRSwbYmCwQiKEwmSPkKQ+b8LkQ3g8GFCMUSvMOVQnAxBgj2PzcBvr
	 wv8Bf+U1KNwSPnSYe7bD7rsuQiQIJnZQbUZAarCD2n4GAMCZaAQ6vbWveUzZiWQCv/
	 kdB73IxBbof6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F146281EAE;
	Tue,  1 Dec 2026 22:25:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A7C652E4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A219E40550
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id js-HFm7FWRBN for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 22:25:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3BA764054F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3BA764054F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 22:25:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 6CA0613F861;
 Tue,  1 Dec 2026 23:25:39 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Tue, 01 Dec 2026 23:25:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 23:25:39 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Steve Calfee <stevecalfee@gmail.com>
In-Reply-To: <20261201002025.1461003-7-james.hilliard1@gmail.com>
References: <20261201002025.1461003-7-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <5195ea73a922be1df5f10a2f67221fb9@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-pymysql: security bump to
 version 1.2.4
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 01/12/2026 01:20, James Hilliard wrote:
> Fix SQL injection when escaping sequence parameters with the
> NO_BACKSLASH_ESCAPES SQL mode enabled.
> 
> https://github.com/PyMySQL/PyMySQL/blob/v1.2.4/CHANGELOG.md
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
