Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF45606A333
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XSbD+kyS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UyPCY4aL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C25D60AFE;
	Tue, 22 Dec 2026 22:53:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id odd0BSgSR4wv; Tue, 22 Dec 2026 22:53:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4096560AD7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980030;
	b=qdh5pR/mEdIEeiabi1RSRzSg3dk4Yzrxvy1I/od+5un+DXpjwiMrQEU9R3XpV4sDgG4V
	 sUFhqum/TWP+R2KcAdlHHYtzAExHIPBrgD1qovh1LaXngJSrgUKI3acaDRm6nfJBkn5lj
	 5/Y4Yv/2YdoVmghTXnnEz5BcYnJSzpMB57cYQ6pA+niuAy7SkP4u0c3Dng6GaZU5IF0rM
	 bl/A3DqWUmvxceYgnPY8hfZJltkJVMDb0QpC5d4SSKIXsN6egJNH1dFX8Vywjeaa7HD4u
	 2nSgBP5K/YHp+HSy1jO9KsDKvTnLkNdT32yrz17W2Cxw+osw9f4Z6yGRexZiqW/E5jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980030;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=jeVg2SauEPjcReNYUx+4yP8sKbwuAzp+r6ePc5MY6cU=;
	b=WcOTBAaAyUIDB/SCvAERWW9JxDkaGrlMyd3KXaKhLRRkbq2Zuw5k0je/Z2eyev3vbCuz
	 lI4RK5E8fygB+H7IkRY2BVK3/rUuRI9TKZuKqd+q0DJKo3uWdy7KI+8RvxyEHd2uMTnEb
	 ztPl5cj//2vbdcSbLo8fQraqxUWPDtJ+MiG/1bJntF+rhRM8J04GQqHUjfhTBgAKRSQ0V
	 ckYAFxyNw4rt/LRRbYPvkcQR8wRx9cL9FEuuo5GxgmDp+YfcAwcEzG3or0Bt+9TCNZsvO
	 u2nF/gZ4A/Zl6pxL4UbPSE1BAwr17tIyCpv4N35O2Mq5vf1jfxK/InouimHSInyMFZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980030;
	bh=jeVg2SauEPjcReNYUx+4yP8sKbwuAzp+r6ePc5MY6cU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XSbD+kySep12CdIV6kb9J3CGoyV6ScDfKWRChEQaDPQmNffkuJP9NVBDz9n2smVo7
	 dLAAThlr3soEKwK0zt446kGIqyBISiMSUEdY8gfip7HIuKAZSHZgxeULHnOcBK6IL6
	 Jpw7atYoI6esO8N5dCIsct9JgwWSauoRFzP3snOXldDnMszsO8MBNWxhfOGySOz+ZG
	 9doQuhwKwKdXaOmgaSP+ESnpXSsJxHkisJ4Gpot8FlDXJ89KFOaUgqZgAVYnCyU+Le
	 yG+kEMepMeRUciuy/s5wacZGjrjAAk81/Ql6bz7Q3VWWCJuau6esosseCfGGB72r0Q
	 gMe9b1ViaqoTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4096560AD7;
	Tue, 22 Dec 2026 22:53:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B633352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3D69040201
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pYcCoRvAUSKU for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3029B4019A
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UyPCY4aL
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3029B4019A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:46 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jqxSCvLW4Wdg8jqxf52e; Tue, 22 Dec 2026 23:53:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797980026; bh=GLq/QyJAcKhdxz9KNPQ4TD6nEDWNKo95/KrYqkxyH4g=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=UyPCY4aL9rGoaPY4wgVpa49OBpaomeaNlPx8RjBCKRvlQvck3hI62VHsQqg5jR4gs
 sQbjvzmLcQm6kgd1OL+IffwUUL/ytisD89J9npvIKpgn7icjamYPDlHqJsdvjdHQXr
 faD82O9gECLRdXrzHjvQVghSWEUJwE7ZLmo9+Lrr5x66GWOv8i5JtjeeIlFyOHj0fK
 QMYv3qY1fkOK6zFOd3W0QPV7f3niB32JYtfsm0Q0XaPKVpxlFv9pAfmOYst9pgg9lq
 EQqZ8wE+/Tn6xmd/HUOZZSci2PH2Zcc6w1x2C0c1LaQxWr0MDyUL8HIzyX2l2XwCGp
 SNu+Yd+DT838A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Martin Bachmann <martin.bachmann@designwerk.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Tue, 22 Dec 2026 23:53:46 +0100
Message-ID: <20261222225346.1490897-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <GVAP278MB088272A4BA8DF81A21B7F6BB8B7FA@GVAP278MB0882.CHEP278.PROD.OUTLOOK.COM>
References: <GVAP278MB088272A4BA8DF81A21B7F6BB8B7FA@GVAP278MB0882.CHEP278.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLXuYooyLoLPam9l4x8qZwzHBn/jqAUOsiscCcxWu2v/7V9AlmaKK7v1XblaNT3qFlSbZsewxApc7vV4GN0WqyRyQfeoUwCu1zZ59u5iNP623u8jZyLF
 Q56ij7+yGAcZwSOHxYaZ3hGELFHTeQmN4Sy6sE4R1Z8afjbA84ycHPawmBmMoy+J/7wHMQpw+O2UW1eylM2IDJEp7/QIJy8ljRY1WsyicjGQEfdRSKHAsZ2R
 k/1fHkjfF0FvP+u+EPahzmtmoeWgdBiAXJUpVd4l1RWYNyAicgUR2PMYe8CVz5c2xc8mfHrt5yZCeq+mcXEl+lFWsQN+ndg25PDr46KsvNzyk+xchrGZJHp8
 OHZHyIX7
Subject: Re: [Buildroot] [PATCH v1 1/1] package/python-scikit-build-core:
 new host package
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

Hi Martin,

On 03/03/2026, Martin Bachmann wrote:
> This is a next-generation Python build backend for CMake, providing
> a PEP 517 compatible interface. It is designed to replace the
> legacy scikit-build and does not require setuptools.

this doesn't build, on top of current master (033496e3b6) with
bootlin-x86-64-glibc and python-pyzmq from your other patch:

  ModuleNotFoundError: No module named 'hatchling'
  ERROR Backend 'hatchling.build' is not available.
  make: *** [package/pkg-generic.mk:273: .../build/host-python-scikit-build-core-0.12.1/.stamp_built] Error 1

scikit-build-core 0.12.1 uses hatchling, not flit:

  [build-system]
  requires = ["hatchling >=1.24", "hatch-vcs >=0.4"]
  build-backend = "hatchling.build"

and it needs packaging and pathspec at runtime. With:

  PYTHON_SCIKIT_BUILD_CORE_SETUP_TYPE = hatch
  HOST_PYTHON_SCIKIT_BUILD_CORE_DEPENDENCIES = \
  	host-python-hatch-vcs \
  	host-python-packaging \
  	host-python-pathspec

it builds here.

> +config BR2_PACKAGE_HOST_PYTHON_SCIKIT_BUILD_CORE
> +    bool "host python-scikit-build-core"
> +    help
> +        A next-generation Python build backend for CMake.

it's only a build dependency of other packages, so it doesn't need a
Config.in.host at all: other packages just add
host-python-scikit-build-core to their _DEPENDENCIES (like
host-python-hatchling, host-python-cython...). If you keep it, it
must be indented with tabs (check-package complains), and the entry
in package/Config.in.host is not in alphabetical order.

> +PYTHON_SCIKIT_BUILD_CORE_VERSION = 0.12.1

the .mk misses the usual header block (check-package complains too).
Also, a DEVELOPERS entry would be nice.

As a host-only build backend, I'd send this together with the pyzmq
bump, as 1/2 and 2/2 of the same series.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
