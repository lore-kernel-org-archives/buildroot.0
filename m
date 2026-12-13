Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B18C606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jZaj/IRf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D281980E21;
	Sun, 13 Dec 2026 21:33:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nMg9ZTDffIlf; Sun, 13 Dec 2026 21:33:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0E55D80E1B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197627;
	b=bXLEjS+/5X6raCECf8D6Z5bMsaTxliPntK1bDe43STasn2/jLuUqeNOH1KMKZr5ab3mZ
	 RpfmUaGrTf739K6Gi5IMxHY48r7cDQF4CyhXiEotOUMErDFoNCPloOQ3h+Th1xbxS7v17
	 6ZXUFVp/Y/WuliIybGVgHOtP18+dCLAhQstpnCHYuXrU1KcA+vwpT1nz9h5oda7363ZOT
	 wTYZH8bgJ4NpmQVmEa7Zi7b2jLCWHocA8/jdh53xgIL5fY9XNNw7U7IfOe5zjNpo8lSEd
	 keQ9cQz43cm5lEYYY6Js/Hbr11adlBwTVLM2YWe9Nt30LkhXqv+5nHANMEKqGIjcN0A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197627;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=QoAsgev3DyHl8KQAOfb2vExyl+iriqvqUxygWLbd+9tKj1dXeZbpe/Khbospd0v3e9vs
	 /cZ5vZ8zDC/hVc5DnkAVH/rIT1t70dAH9vDBCx2eH/PupxkNIhp1EH9ORpwRbjetLLL/j
	 9YZYEfjbGSnvqLZbj04Ae4uBZI0yCO1AIcFiGH+VSSe0168FNhgc3pOJjZip3yWzyl5jK
	 udRz9U+luymqTWlUKYK2M/YWdsoaGmLB+vM6TfHzfpEoom1gg8aGhj003kAz7Fv+HX9Xf
	 U8mdR9U6QJzQWlBHnbCCUxAScB0n87DU71tP+8W3MZq1DWIGu/5veXUaVB7+4pHwC6w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197627;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jZaj/IRfgAlwf0PPqexuUrQTRKEkOl70+S6zJD+1lbyl1E1mft0ZL7pUqK6dUtTVy
	 Wp9hTNy7PwVgoihLVpJWJiOwvH+AHHUlt1N1dTpbZxkAEvLJfdjbGmHfv6VgB3hdJZ
	 EYcCrHdtusU4gOF7EbJCGNRa3qnKZ0F+f9rMfX1LWow7SdWgnSkibnj0gzkg9Qreuv
	 lBXe7VeaWkLdjsVs9aNLzSTqL8n7FnfCEmU0Q1wuMsYmY+XFeBFZ5GUD5HKTeOYihE
	 O7WPPc3aOaM8OkOu1eF6bWW47h/9m1iAgCSbGe0Pp3SyM/ndjwAnyTeG6GieLwdYwy
	 LEiyFsXf9SmYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0E55D80E1B;
	Sun, 13 Dec 2026 21:33:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 186B4F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:33:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F22E080D48
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:33:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s6DI1c2nMFM0 for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:33:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5582C80E1B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5582C80E1B
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:33:43 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 49F4F19F574;
 Sun, 13 Dec 2026 22:33:41 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:33:41 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:33:41 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-37-james.hilliard1@gmail.com>
References: <20261210223840.3536640-37-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d9a55b20fe6f09452762b4e210fa1ee3@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-tornado: bump to version
 6.6.2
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
