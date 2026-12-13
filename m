Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECB8606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QIA8LCZX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CF30406B2;
	Sun, 13 Dec 2026 21:20:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vog1E_X_plIT; Sun, 13 Dec 2026 21:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FB2E4064E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196803;
	b=UGSxtRYwns97NVyiVYFsjPseCBPlnnJ7EzmU90YPyuCrPRaTia35v2V8TMYIeo9VxE6p
	 NLNnl7yc+TIMmgY2F5MZReIQN0/62x0vfChG7KZuD7qQEwgJiaI0zMTxtSglb9YLLSpNK
	 9MV43yO8dSb9WqoS2s+S8cOrQdP3MZ1LbB42T4YBTzwfuUlk8vVr+BihvL424qFPCWhW6
	 ln2jIwLNmoULpAHoh/aQcCE8RSCJuTpqWR84kvNgPYf+hASRl4WM8Div+SN2qCKPorUKd
	 NoB9vi5/XokajOl2lIK0q7/ooxAzg9hDlaDNJtD13jzN7xG8WIz79YvnI/9k+aDdQMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196803;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=DIQZ3GxUjFjEChuvO8l3N0SJBfFnCGtl130PKnl38OSmev7POiRURdljINLYydHkh6kN
	 RJYjzcfzcNI6WqriPN0xRuaVmJ6jqMtGqGuHTesOj68J+ngAlzgrTMiKpWIAgp2rXAlxk
	 84R2q3ZYuNzS5fyawTOUJSMRhc1kaF2T31KFoYpM3dkT8RV9D2x/g0r5V3etm0Rsjyk3J
	 gi6+hvYpJpeqahJO/zMAh+/jKjGgIL/7DqK3X3NfjSUAx3LxjmXg9AWauUsmsJKtYjkkz
	 E7p10z9dJ0Uf71Kk+3sGTGyWz4s5hoGhrGHQpYphulBN+v7PNvVIvUQWIdM+HWXLlUA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196803;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QIA8LCZXA/cklMvEhzJIb4zSgOvuib3jx3/wTzmBLEyQStijglSN5JgouPGo8iM4C
	 cfeDApVtcyFOKSA7IwjFWIElpFsgqt2eWbKedkC+ifGYV7XSrCxRGqYNo+OZ8VVTh7
	 1rBPGLffDl3jvTkWMKx1f9AEDPmTzKSNAIaAKVdN1iRGlI+wW4ril2EoOhE0XAAhvA
	 pd7KjSGu355bTund7nkdezCvKx0gNKT6NwVtH9NTBTgiuIP6MqGwog/DOPmq45PXvv
	 JzuIMCEWfBQ6WdNTzH3gFSEGKlwA9iDwPUVefw/HKLHZCZxxh4i6bxJHOpr62NKpCA
	 5CSQjPT9ChMYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FB2E4064E;
	Sun, 13 Dec 2026 21:20:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 08EB2372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EEDFA4064E
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iFTCBFp8nQpX for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:20:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5B74D4061A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5B74D4061A
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:20:01 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id A76C078034D;
 Sun, 13 Dec 2026 22:19:58 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:19:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:19:58 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-9-james.hilliard1@gmail.com>
References: <20261210223840.3536640-9-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <f00c5629e7dcadbf53546915f004ae59@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-engineio: bump to version
 4.15.2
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

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
