Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50831606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N9LkyVVG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F2DBE80AAB;
	Mon, 28 Dec 2026 09:13:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I_RTdf5VE5Xo; Mon, 28 Dec 2026 09:12:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 209658086C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798449179;
	b=Gb8QWSkRlE0yWwR9gdXufS3Ldeokhynvm+5GHOUtZvThEbMzDdaP0dwjDk/YkI/8/07B
	 GuMgZSKI7MadCNt1xuowTLUoVFlgCfWoJ7PdUXZqqJ/XXrzZDpmh6u1SjTJSGDFo6CH8R
	 jP3PXzmjm5/J7JNwzTNOpkIEnM+1YQD4lhZB5IBrhhEizUAGjkvWKSXLTiZGZJDZxYsNn
	 JI+1GLmEP2uaKEtzJf/keBonK04IN3HimB5KRkGl9Veql71MzU6Q9W7BlUItR5JGKd/eo
	 CcJiSmVmdxzOLymYYLP1gpQTqc11e6qJQYkUnUQz7eMUfLeuQ52LP3FtHwsceOFRtuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798449179;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=koceqfMx1kRIFho0W3zVZzg/Zi6Df/M09HXRV5vlXuE=;
	b=E3GnwLM9+gcbyhZHEOGEEnhGRBFS0Zfkgtf2vgjVOjHmCfzd2jS7lJSiRHmaGS7q4/l0
	 fKFpAhea7+Qmh7ax6DGseefhS138mE7NG1nywKDsrwLlHwNqljZyxMv0VFr4qPypMQlZu
	 RKKZbHqU5H3Eqo16jeN78rd2lXjtGp407igQDyuIP9BilveVz1XtqFzMcFycBCyUW0S6W
	 XTkKrvIj7gi4VocACLZSfWH2OhKHgI3eQQM2HH1jovONxr8k7UmcR968KGm2ek664dZiJ
	 bXzsIWyvnoExgSCED9crqWYbIKjFy2nauC7F8qfgMPvE8KqxSki+PGe/zN8awkVL8ng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798449179;
	bh=koceqfMx1kRIFho0W3zVZzg/Zi6Df/M09HXRV5vlXuE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=N9LkyVVGMliTxEqwOu2sJqVWL/Bem8Ngf3y0UR/3kLS77xTkd2hx5AG5swislv1yP
	 8ejXo1fhdBnWmJYz72g+C9D/D77dHUWAA91J/4rN+88yv9arLMPrvj/hHlYUf++qm3
	 BwfNYiDNu0oOmbINrI5RNYaczif7rMnY6ppT76NaD9hnz8uDXhlsSqlEjKoCMygf08
	 gi0spMywmp7lTjsG2FFs9lKqAf47WWSol6AJqaF3VwhlWyDmh7iKR3qJgqxO6tmHtg
	 Ip6zKuX+TxnZAL/5zoHJDWqfC/h976jNYuZh095Fj2EQvjszmvct8VgWIUJb9m0Er2
	 ZX6ddnOla5Sag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 209658086C;
	Mon, 28 Dec 2026 09:12:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2C5631A6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:12:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1E1E0400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:12:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XFLdGd_GKckD for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:12:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org ACD474008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id ACD474008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:12:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F3DDA1A1C76
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:12:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CA65660776;
 Mon, 28 Dec 2026 09:12:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EF91F11550051; Mon, 28 Dec 2026 10:12:52 +0100 (CET)
Date: Mon, 28 Dec 2026 10:12:51 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azIoBE0z9R6XDYmp@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-2-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-2-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/kmsxx: fix static build
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 04:35:56PM +0100, Giulio Benetti wrote:
> The bundled pixpat subproject builds both a static and a shared library,
> regardless of Meson's default_library setting. Linking libpixpat.so
> fails with a static-only toolchain. Build just the archive in this case.
> 
> Fixes:
> https://autobuild.buildroot.org/results/29c2ace95872cbde505855a77d2b8af92b1da7a0
> 
> Fixes: b6274cf27ec5 ("package/kmsxx: bump version to current head as of 2026.10")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

You got some upstream feedback, which requested to use a different
approach.

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
