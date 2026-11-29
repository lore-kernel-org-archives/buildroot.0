Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354CF606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 18:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nWfNh9sk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 05BAE6064C;
	Sun, 29 Nov 2026 18:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x382B_JzejOb; Sun, 29 Nov 2026 18:34:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2472860608
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795977277;
	b=KlPTdMSVbt1dpbwYJOx44pHrcu9KsTQAsQMDNrD0sbmqGFChXtbqwL8fbrhoeQA+ZjqH
	 mj7uWWs8rtragWTLYaAdivKv7v1mBdReEIcgjzA+aM6rUY6LJOnvME0jXjP4pgQCvkA2d
	 quNgjBSNrCKK24UmIRsWlxg5XLEtSti4eiWwJEyrYmUOTCumx7PMKJd3WnnSeGsCUGPI2
	 GtmVqu6l5cc0yKeFCzsnFNcJKtwbMfQntSuGYDAIkjYq9P+KzjuO/MkE+SShxJ72GRohf
	 c1yHtdCnHyA8WAGS3vi5fu+wfDyYGY5rN4eqLCRCWJO4fxZ0FlpgLie+kkx3nKN+I0g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795977277;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=kP5aKv5CWRUf3mB8oj8WSHnrPKglAAoSlF4bFjLr3Cc=;
	b=Ei8z+IbQ8JR6aSNiZEyTVImPF3DNC5ibPuyzRd2j6tLsvKFm6eHOdXyYmQPcABUpb7Y0
	 2b3r6ERH+W92uTxkFZQf6Sk8o3Tzs4v0nkWTm+Z51ifYEjaBSz/I+++KVjBOaKQNtf9Dg
	 SIpYhJXDMXlJl2zZIhNXz2gJJUz5rl+HVy36gGb3JMduGZ2zu1/MDGKpJRLFnETOpMN9M
	 VH37e7PK1udnPOGo3NMiScmi5vZ+rRhpf/g/+k9a00J/jYxcZMBghjWFmWZWfMh8IS99K
	 yulWwkX+cHEzcpGCulC2hwthQk+/OsqydT+XUH3G14pmS31zY+3bt2WCNoTs/7h6t2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795977277;
	bh=kP5aKv5CWRUf3mB8oj8WSHnrPKglAAoSlF4bFjLr3Cc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nWfNh9sk0dnC9xu5HfRrIsY62zz3/zHhCrWIkfHVN7ncR2Kp7vStr6C7ucD5d1non
	 CLAVscmtEfPgDorrLtDCdZOhlOYRGvxgBwgtrkTAAw/Dxmic2Mb6Mgr+Y1gyQvPigk
	 9hXqy4OEDX9BTjiAWc+h8z0Kft5cTKmHLOI1kJ+jKcBooqhu3Emz/GkTjrnKZBU8Ik
	 V5xBQSPuu9i3WQAUmvzQrGlEWbX3vBkmzfKn/ZsS7Eb1GHj6eabe5nQ58k8FNVf+bP
	 0cILuTpAXTAyrtGfgoDHTBX9T1HbRNrR2+GLo3qAkT7t3wpUPHUpw+PJm4KVeQtHT5
	 EIYfYFON/wyfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2472860608;
	Sun, 29 Nov 2026 18:34:37 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 99BB143
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 18:34:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 76DF7400BC
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 18:34:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MSZ8LjOJy9jn for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 18:34:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 545BA400AB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 545BA400AB
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 18:34:32 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id A442113F89A;
 Sun, 29 Nov 2026 19:34:28 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 29 Nov 2026 19:34:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 29 Nov 2026 19:34:28 +0100
To: Alexander Shirokov <shirokovalexs@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261129161020.470765-1-shirokovalexs@gmail.com>
References: <20261129161020.470765-1-shirokovalexs@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <6f780ffd28e30fd001f0e8e3613c2bad@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/zellij: bump to version 0.46.1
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 29/11/2026 17:10, Alexander Shirokov wrote:
> Changelog: 
> https://github.com/zellij-org/zellij/blob/v0.46.1/CHANGELOG.md
> 
> Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
