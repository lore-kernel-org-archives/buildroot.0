Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93FB606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YPqlBBHS
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 907AE80E17;
	Sun, 13 Dec 2026 21:28:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NuHnhhqn3lEu; Sun, 13 Dec 2026 21:28:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE52E80DEE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197327;
	b=tIcQDUHtMU3SyT7V7oE7iENwdtoGwddCSP+ABQMh5ClW8J+jShl6AoPKrn6nO1+5wNi/
	 do6Z06Y8hruq41btA9pFZyuogfM7wvGWl6r0AjM5/iSwhVyS5+r/lRlYMbRAnfYt5itYX
	 X0zlk+6D8sZgyD7TDw7t0rReX2Diyi42bCqTgx00+l17l9xjg0l1Iml3qbFOiZOfRvqZA
	 fMuOlTboQjjallMHsuC0eJ+aLQLemHM+XZ5K8G+kMkYM1Y3E2qsQ9vxAEozAr3VXbIznU
	 1VqXWFwgxHd1lEje8I2IJwYPkfnVehZX8OHussbwnhet/N7F+6fmClA46X0rLoesjeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197327;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=TSztCN2yS6NFiDl2n0yiJ1gwDfkoapiSEYKDqMQkyCBD7jxKM2nSjpxfy0UiUJW1Ou3r
	 rfmx3fG2AYNvcf3l3xvN6YIj/H88byt7X69dMWsBkzYUMEbIapSmTCYujci1jONtM0EAC
	 XHZIxLoCoYDOfa2PVEKuyX1Syugxgy+0BXx0SK16lH6g5SXOh9mydVeJY7Md/5x9zjQcH
	 DlnRhhJL3rnNHH8hGBiZDeEACm4dEeJP+EAsLmgMQkyR6SvwFuqdO7qmV1wyDTV0Zx5Ce
	 VuJlWSOFBnOLJXZe8ur0y5TlpQLdSMffsiUIAyJOKP3aWw/AIBlz+DTDLYZpEgqaQbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197327;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YPqlBBHSzkFJw/OrVbuKKL4mYDpuvt5Nxz+jslpQ6ARzyJe6DhAlmbQBafVj9t+K1
	 ShxkMhRNvSih6ztH7ZXddh4+iBGJ1CpbJLlv+FdLe9oV8dujNIPLlCW77rHK+z5KF4
	 BAEk7+W8q46V0FnZ3026AbB1i2tZmboMxUZNN/uTjpuOT5MsrPtCnBTzGG06BUJ2yR
	 y0zG3bZFopmOyjK9tHo6Tvw+CiBUt/fDdJ9ql89BTn9Yact9tpsqbb1Izn8kxuvRSP
	 T8r30Hh+/m5qzOLHZ5ARQLPLbb3toHV7BQgJkebwSNb8gGiH7/C6U2/4gtQ47mwEMW
	 zyM2Lkxty/TQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE52E80DEE;
	Sun, 13 Dec 2026 21:28:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 92AF5F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8446780DEE
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fpsKiaH3NDnw for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D27E880DE1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D27E880DE1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 02C605FF88;
 Sun, 13 Dec 2026 22:28:42 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:28:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:28:42 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-32-james.hilliard1@gmail.com>
References: <20261210223840.3536640-32-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <13b4470369576304eb89371958f4de37@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-socketio: bump to version
 5.19.0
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
