Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9CB606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 10:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Bv8NTclW;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=4V1appJg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D17636065A;
	Sun, 29 Nov 2026 10:28:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EHCjA0lMz703; Sun, 29 Nov 2026 10:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 08F886064C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795948126;
	b=V58xL69FGgXEJVxNBvC+mYWKes/o46w49fJ+n4VUeDk8sKfLZKDvTIlo7iNGl2+b9LaZ
	 Fo/ddvl3lFlpd0xKD0CZQET7hgTs/vWK+avYMfn/2Bo2uucECD4za2tIirKmNU5nAGmJm
	 yZy7On5OdrcASZMFw+2HtnwFG4B/ZaQ8T1f5HPhpAq8xS66xRU3wNSfQFujpSFBHpEMPd
	 /wIcKwR6WSzqHV4TfuKDk6h17/+BZFawPMSlAb/2uaC1Rw6+WKZ4irzXD2sttdqHWaNjR
	 CDpVS738KFsWy8FziXxYBK6KefCydaY4nIaUldV8Br2hg0pbLgGaTcIgImFayqbPGoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795948126;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Cc:In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Ar8Gf4qSNbNZtN1KxsOuOLmQ4kPjKjOl1zdyZ3dR660=;
	b=JpfEpZ8CHfLjwl/QXxc3y7qe9r9sUkwbeVxNDYC7DlUINlla6DRFAC7+a/KtZ3xQ1uGo
	 RIhD4mMeLr2p/5lvMCxHUUZuHNqa4ZG19DaCWGHvFR2j7CG8iLThT2AD0Y6hld3Ypc4Mt
	 e6seIAesAlAlb6gLeW9L25zuQT7amDJuxvYlSNGjhhspck4iPUdkv0TCDBS10pMo0fbg2
	 Q0eDDIrYTy1htiAqRG2pYae8nbKxA4v9Wy4n7KuH64jBu3urFE+claKyPDF06ZeX5+FTh
	 LTX9zCp5MY93p9qgqGE2Y9em7oknOeUpBNipWXtZUnkT1QTCdB8nHiZeIfe1MScl/mw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795948126;
	bh=Ar8Gf4qSNbNZtN1KxsOuOLmQ4kPjKjOl1zdyZ3dR660=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Bv8NTclWm6egv6tNPv6RdF+ve43vd9p5FqBf0WZhgcAjSaQ+Fy4N/kFmDoFdnZ+uK
	 6U//RZIAT5LiAAWkVVosbyleE6YQ+ahZjGbduoIvjTyfww3AIKBVbMJTao2IuiS7J9
	 nyiUpkKuMhQ+hcCHw7BAuh7rXMafaW/uO0d92eawJOtYZGwPKYYnF8ZGKf2SMJD9UU
	 LXyxR3lXdHdEDw9PAu+vfdxu/rhEM0giDEmzYyoHa2VwpIpcBbRI/wb+YupyZxlB/9
	 UO/WS8lzQS/0nkxwBWX01PTxdng2U3Xhw4Spc+jQNwln9xmJ0DOAul2YSrP03WBZDT
	 H106FsBKHTAOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08F886064C;
	Sun, 29 Nov 2026 10:28:46 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DC78472
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:28:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1FC40807DD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VSuO9KEBIjNj for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 10:28:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D68580AB5
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=4V1appJg
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5D68580AB5
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 10:28:42 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=4V1appJgo+jpyAERRz73UT9YUHIwi26RXHuUcVL7P59MH03W0iWr/msFVCYc5nH+jSbIhB7a1NtMZwskJ9OEd6iKWy/oL3qVx6imlnnCwkVtlO/M0i5ET/QtGXn0Q65ETTsNSpviHf3nbqAaDI29b8hcxj5eYsj9pX2ZnphiO1b+OZUmxyIuLTyuyoPfeYi7PByiLBH76GQwPiW9RNQrLERUC2MzV1CMy2dWvFzkkFXE5ko/+EPpEsATt/EiTjgjOr7zqoY/2h5Wz/IKqCJT/Pg8tS73pf9z1sD8XsE1UAyEdcZRbxs//IxHZjEkI1yhwrnhcZNpNwdE6poxX64bgw==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=PlhfXhBdlOovK30pzDoQJaU8Bc3VzoiG3+/LS4YJp1w=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1128450159; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 10:28:33 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXc92-00000001Zp3-2Vdc;
 Sun, 29 Nov 2026 11:28:32 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org,  Thomas Perale <thomas.perale@mind.be>
In-Reply-To: <20261112192524.103778-1-bernd@kuhls.net> (Bernd Kuhls's message
 of "Thu, 12 Nov 2026 20:25:24 +0100")
References: <20261112192524.103778-1-bernd@kuhls.net>
Date: Sun, 29 Nov 2026 11:28:32 +0100
Message-ID: <87h5h07wz3.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/php: fix build on i386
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Bernd" == Bernd Kuhls <bernd@kuhls.net> writes:

 > Fixes build error:
 > /builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
 >  ext/pcre/.libs/php_pcre.o: warning:
 >  relocation in read-only section `.text'
 > /builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
 >  read-only segment has dynamic relocations

 > For details see:
 > https://bugzilla.redhat.com/show_bug.cgi?id=2428281

 > No autobuilders errors were recorded, nonetheless a backport to LTS
 > branches is advised because other packages needing the same fix showed
 > autobuilder errors for older branches.

 > The build error can be reproduced using this defconfig:

 > BR2_i386=y
 > BR2_TOOLCHAIN_EXTERNAL=y
 > BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_X86_I686_MUSL_STABLE=y
 > BR2_PACKAGE_PHP=y
 > BR2_PACKAGE_PHP_SAPI_APACHE=y
 > BR2_PACKAGE_APACHE=y

 > Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Committed, thanks.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
