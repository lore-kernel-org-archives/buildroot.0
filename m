Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C790606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 11:59:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pF+bY+7W
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED3BA4066A;
	Sat,  5 Dec 2026 11:59:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iRe5JxSrjqXo; Sat,  5 Dec 2026 11:59:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0D8354060C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796471996;
	b=M54fG2HTSIakTM8vK/eo7dZ2UhoZpIqrl8cwPKR5OvtCmQSIKlh10WC36QeZJRBzSIqi
	 r0prNr878d7q0AGu5WTcjaLZlrUd4K2X/EbJmyFgXqH/cocciI9TFIVHyVUUxuTPNHk55
	 h7gk7V+4w0uq8sPJWcFjNATNTa3PgB5xBqFEdOzstXcra1JEA0DFRBiCmCZvLLvKs3dVi
	 Vhawm+HnMTGRKSNJIKJrVOKY2Z360DcBDMxeq68Cvh4yiG8Y/bXMGdMSfLoC5/orm5Xyy
	 yrCaRfeHPq4jlzitcn/GxrlzqiRJO60J/DwCwvikt4y6BR04JKo9ctmxXaUwvRuz9+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796471996;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=azW19f/Jn+4/OPu6gTjpF+DTL4rtyTYIxP3soTemn9E=;
	b=rnjQlRJsNIN8SmyDcVAxMVbx2VkpfDDjbcibuB2OsXq54tI+DDNyabQuDShJ2xLsJdAJ
	 yhtPUbNWjo6ywBNGCFRCJ42d/EygTqsxoczdl9/W7mzHIidfmQVVUESIJsURuFRbcGA/s
	 cIzVuhl7HgMMmcKNClqG922QGLG51d/71/DFZETv4dgWuMWS/a76fX/wkwH13UQvSiDcZ
	 DeEp7tovFBds27SC+xHqknoi5/gz6Lo8dqQ0PkS00x4bg3ZLz+GdmQxYaJk/WcPi4AN32
	 6PWTZt0Ax6aK31PQw18//Y4TANy5jnazxsQ6IEhJFAI2rrQj+zituXf0zDlx25xyyRg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796471996;
	bh=azW19f/Jn+4/OPu6gTjpF+DTL4rtyTYIxP3soTemn9E=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pF+bY+7W0yniSFcylE9mgfiUY+XW1MbLEsP4DnMNUIsp3uUgTverpe4DXFv+B3hl1
	 ypziPEWlEQBVyWPCIWhN5FRzEwqcH7k9G4e1J6F4o6KjHeGbhBjNENLJDePl5+gYCJ
	 1mBEwnzaPM1ICh2hefy6Vqbp3DM6cemM7APSVbp23qdu8alO9b3LShU1D9h8Gy3dGr
	 h1fik1oXnXIUR1Y/6I5tbyOqMpAbAgE42D5qK4bJeQlxjnRrrUZrLAQYjZ+zhb7S9x
	 XQ1thruHfPk0NOrwPKStAHfrsAEK3jbVenMsKlqst7Fo20obljWabDePbGoVtE/Q1R
	 tPrlCKaMNYI4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D8354060C;
	Sat,  5 Dec 2026 11:59:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 53EC02FF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 514D06060D
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u5v8RQZkbBKT for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 11:59:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8131760606
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8131760606
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 57E322003C1;
 Sat,  5 Dec 2026 12:59:48 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 12:59:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:59:48 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <20261201023908.1875763-1-james.hilliard1@gmail.com>
References: <20261201023908.1875763-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <24a96ed2bffefee0a93209f00ed9e24b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/python-pyicu: fix linking
 against ICU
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

On 01/12/2026 03:39, James Hilliard wrote:
> PyICU splits PYICU_LFLAGS on colons, not spaces. The combined -L
> and -l options were passed to the linker as one search path, leaving
> the extension without its ICU dependencies. Importing icu then fails
> with undefined symbols.
> 
> Keep the library search path in PYICU_LFLAGS and pass the two ICU
> libraries that PyICU uses through PYICU_LIBRARIES.
> 
> Fixes: c15e60c106bc ("package/python-pyicu: fix build")
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
