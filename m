Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B72B606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OsUD5eCU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=T/ycB3Ma
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2878D60AA5;
	Tue, 22 Dec 2026 18:38:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k9VuotO7Brlt; Tue, 22 Dec 2026 18:38:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA77B60AC4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797964695;
	b=ealsN2+9SN4mhWc3Wh+wz6fBPU0aWR0OTN3MWUhX4in08o1R9xAH3OsPNY4Q0GDeYKAR
	 Mcm3j1B85sSaKApQSyxjPMfzjvNCL9XSYrPGtffDHlkAwSfrIFMCWRiK5NvqnPyRlTyfg
	 t9HNlfNwBnBNLUa8iSoiPJi7BK3GtNip7KEVoTtIirIr4JrDWHiusp6IrN9errl3jRleQ
	 Ig9dFm+i/1EA4MZs9KYlGXL3qj1nkdjinPw4fnBehx5Tt8Xs4dU/csUkOfLBce+A/umJD
	 oAN8VsV6+qL1lesKeRymrPh+3L+beYlQGS70Isc32Mt1xr6dsSY8rKunDwr1rzaPKkQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797964695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=ncMImIzxilZ8TqUzDD+MS97Yhb1dwIuxTE5Rnvc/1Rs=;
	b=ZokB/EC89As79oOewb4wkDkbUL4DmGNEBPk/tKBbBA5bUf9SGfXKSSMl35neTxhsM/ef
	 1pWUzPl8YTwkUrsCeAph0bjPTpxrYbClPOc2ZBe//pB9E8OC288m4GPT+8Lh215ZoTHFz
	 x+t8CiN5u+bD1pzsYwcqPHNIvf8qt0i+ny3HJPrrZKmK6bfo9r/OvgtKFvvyygzeNYlxO
	 k2FYQmVHttPDAJ7hOK4FU4b3LUVVwEmheEE3973c+oKSueu09/jm/VOod9cIaPku6HKAZ
	 RkzYxDDPWwbraACnTFvBZszNuW6xtGOaNIf8UkIeM9Uy0wn4nN+9Ng0JFQQFoSrL4/A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797964694;
	bh=ncMImIzxilZ8TqUzDD+MS97Yhb1dwIuxTE5Rnvc/1Rs=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OsUD5eCUhSeQ8CzW5JFs0vgZOIn5FeQEcPMEBSC74/tk/vCfy07w6Q8zcRklEUruW
	 KA5c4WqUpP3o9YgkbD+N1OEfacQws4dTpsNU+lgaPFPu6Xq4WbYRqcwSOXM96P7tAs
	 4QFCRVQ5/+fuLe3vsYPGGklUR9rzY7wM2N0sNz6StHFjgDYcxkyCzZ5KlVzhKbibeo
	 464ykplsFfnmyK2FSPCeWQ0MMjTWc3gtYStBhR0NZ3X7qvtXyI5c7Vex2PGipf1VNg
	 8KAN1exidJFTu1fNKbOHJo6ELZBuzLLbc7hRS7AHn0Tg9v8MBsOfrbVePgG4v/sxig
	 9MN7KTYq2VJug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA77B60AC4;
	Tue, 22 Dec 2026 18:38:14 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CBF4F352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BD31B40198
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TEEfKfyRt5ur for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:38:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C921B40098
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=T/ycB3Ma
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C921B40098
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:38:05 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g4kNxAVFc83fQg4kNxTWpU; Tue, 22 Dec 2026 19:38:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797964683; bh=F06C9YrVuIMXnzcMDhAymASLTvrKWcSVbGKVrWv9B4E=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=T/ycB3MasvMIu5TNZY7X5Qykn+JJBbeZxQ6g8+TOyMhOWaE5Vv2UTytEgmLPjtH16
 pYQgNmHfcJC1h3WugjfIio1f8lLpVBAY0DuASJIWGULn9t0tIwMtsgY6YGDOPkT9+S
 UcCOxeAr0Ce6gOORzyXWqPxBMbZ/r5lGND7u7/PW3FSh2OVJRWnd73sW1UPbozWEWK
 J3eoOK13cXgMzEPYLMyHn5AVsxdWv8nye7p6XPDlywntnJ/YFP7N3noR2+VsHHaQ8d
 4my2k/FuwOuyT/1GJ/brcMAC6NZf0PvDULMFy4VnsrUB8/0KgrWWcLlvy5oq59NM1L
 dDDSXWkBfA6eg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: francois.perrad@gadz.org
Cc: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 19:38:03 +0100
Message-ID: <179796467159.2252777.5517376367369228034@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260108171928.669166-3-francois.perrad@gadz.org>
References: <20260108171928.669166-1-francois.perrad@gadz.org>
 <20260108171928.669166-3-francois.perrad@gadz.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBsEfRqHgHvvGy1IBENjSLrahiGEN/LfWSGZc3Tld5N7WoOOB3PjJF87XpJjjU3z+j8lQCyQVRkZGC0rvQw9f5MODuJRnWCvCU8B3KCp0hmQ4xAzYnpP
 JvstXWW7BvTu34Y+4uAgObRKKr4T3p9uhOo682UGCqS6ADoFjwMqzEWz3yqbeIBj/LCxuEyITaqnlX1trDBvtaQ9OTByeWXTynMmIdNhjTe2k7nuO9Cf0SUh
 D6TUtFAw65AdtwtBGxZCRl8x2iBaAPj10yu2AcCRdFw=
Subject: Re: [Buildroot] [PATCH v2 3/3] package/janet-spork: new package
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Francois,

> +config BR2_PACKAGE_JANET_SPORK
> +	bool "janet-spork"

The submitted ARM QEMU test passed, including loading spork/zip. I also
built spork with both shared and static Bootlin x86-64 musl
configurations. Even with BR2_STATIC_LIBS=y, spork installs zip.so while
Janet is built with -Ddynamic_modules=false. The new test loads this
very module. Could you add depends on !BR2_STATIC_LIBS or provide a way
to link the native modules into Janet? Please also wrap the help line
flagged by check-package.

> +			--c++=$(TARGET_CPP) \
> +			--c++-link=$(TARGET_CPP) \

TARGET_CPP is the preprocessor. Please use TARGET_CXX for the C++ driver
and linker, or omit these arguments if only C is needed.

> +			--ldflags=$(TARGET_LDFLAGS) \

Please quote this value so a second linker option is not parsed as
another jpm argument.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
