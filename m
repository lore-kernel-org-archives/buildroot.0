Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF06606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 22:04:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d8Efwge6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=EtsPIbPo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8143606C0;
	Sun, 13 Dec 2026 22:04:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SQlRACe42mXK; Sun, 13 Dec 2026 22:04:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DA97960693
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797199467;
	b=Tn6pse2X7oKotRSHQYz/YI1YJIgJ2x4i5RVdTKNIe5e9ZjVrt/JxHtonh22DQpd85ncw
	 i/7AIZQFOX8d4s0jfzXaXbQJ155zvD8kZOxi8N21/ZzDo9wd7VIbU+X4iQOIyUTxFGwr5
	 WRKA6PeoW1ABRtdSyMwMCeZPmZZyHGC9LXXX1d04JPsVXuXUI8WnYj+QTLYztNcqnhjUt
	 2zqKyCl0EVdJwAF8gBCXw9oOviQuXGF8Yk3KERobTwCq+H3exbQ7yd9oS3dY5IpfqMC3O
	 XbKErXA70YwJkLBwMM9g14ypjAm9tj8QA9vaPjvI97fFAfc2B67CkAD8F9RANDbMf9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797199467;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=61QvEiwqu1k+9ar+OfgEAhg8dkg4L+ZBGlCpseis5xk=;
	b=k8PEQSqRR+EGKH2MahMNIO0Vl7LEuWonFORlbxGen78LEqHP7To5dIUpO6lcyeXjDnZk
	 h4EFdXL5/iSDcODc+MiTIqR37dBCLtMxXpdSzrHLLEw0GyO2NpOx6VzhcnVNiTquxqOGw
	 7vZu5xKaAJVB1TJNZi1iWauMjqYJLQl4gSeqyM5QVj+5ULrW1rlFiNdwAj69MhJMn0Pel
	 5yfVI9IHJlG552RFcjBwICGMaD+N8heX+A+xLAuIfnKpExgoyKzgZLVNoeULb7V8HsX0O
	 pee8X0jgSKuPTX2MztQj0ehSLD+tXLh1V5W4Fz6MWXW6uWIxlx4AIksP5jxJ1Ukr6Dw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797199466;
	bh=61QvEiwqu1k+9ar+OfgEAhg8dkg4L+ZBGlCpseis5xk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d8Efwge6WzLRsJTulgbfO6z5IMTn4hTRHKkM9fzQQFFY4amoBlxSH5cS2cg9ZGVCH
	 k6Kla9L6NRVEvzkwd3lq8e7KGSzUXrF+3Op79VTrltYeDz7QGHlSGK1dmJdyZzMgLz
	 6l33pp5J6ZGkeMvnYnzwX/sspeeujZN77hUqN/k9UhKYxJzjpO0MF7yvH1T4BjMdI0
	 bY49yJ8BjkRZDlrLP+5xLa4lLRQAuxzw8Dc6c8I01qcpDibLX+mp0nP96Ife0LAVQB
	 Ugpj6LZaEtQ+1N1sNdEjXDyF/AUxIPjrqln2eXtWvUO/0+Azf1/uw5YVUQQk2/Re2z
	 sCVmo4urDapFQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DA97960693;
	Sun, 13 Dec 2026 22:04:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AF0C1364
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 96C6980F2C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AssRnV2hK07g for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 22:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7799C80D2C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.102;
 helo=smtpcmd10102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=EtsPIbPo
Received: from smtpcmd10102.aruba.it (smtpcmd10102.aruba.it [62.149.156.102])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7799C80D2C
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 22:04:20 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id crg3xYDdmW41bcrg3xfQj8; Sun, 13 Dec 2026 23:04:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797199460; bh=IJmVe0lK85y7V5FNWfEsBMZhIiIohAcbBOnehN89FVo=;
 h=From:To:Subject:Date:MIME-Version;
 b=EtsPIbPo2YImh7bm4uR7/MBHz7vD7eVQNd7eXA8o8GhUgef2SBLF9AdJph1osO3S4
 41lA20ZVIYI1bjQrV4E+HTRA1nUc2tMPAYy4L+d13DG4+BBOK6+9XB/ZzUajz34a+l
 wdo9nVGvEVSEv5/iiBmO6kEw4LBD0xWEtxMDAVcPurjqeHREV+z14KuWej34+0c1QO
 wnSsLxj0I8AHnRDZ688tCFzz9BN2nyzQTU6HVHmfNc3PVaDsK0Ot1TSDr82F4zCkBK
 nHZRDMEOL40S/Y9XZxCme2Z/wIBeIT3eGKQ+dubygxCkM2NPIe6fgt3MduexnD20YH
 O24q/u9t4s1kA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sun, 13 Dec 2026 23:04:17 +0100
Message-ID: <188da396dd5417a2a92d22635f560afa89c19ddd.1797197848.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
References: <cover.1797197848.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBjkzEJD1bOWJ3ec22VXY0mwy6LZP3ZtDOqzk5c7wQ3jZbHcF1Lt6TajK99P/1rhWeAFupYOC+v2JpD7krftJDl4GdXtcf/QXGO8/dhEor86peaVr2jU
 /UR8XZ1M10QXyIr9uTNIYkYPHFwKbhjjqWkakNujawH3YBmyhWxuWw5s3UeEDnRs372JMhMdydTggAgbHKwYXHwokbTg0EhXhBfbAoVuSwakpUMu1fA1Ras+
 d+dmjpJczvXOEJhMdcqpdz89hW1bUPxF/qvCgq5M6KedIK18nnmAWuMkqZcCr2EwIk9khNgZqGGmaBBvU9kX9MzGpzHI0C1UtxPdpMAIwnA=
Subject: [Buildroot] [PATCH v7 15/17] package/dotnet/avalonia-src: new
 package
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a variant of Avalonia built from source. Avalonia itself is all
managed code, so it is built with the pre-built .NET SDK. The Skia and
HarfBuzz libraries, and their .NET bindings (SkiaSharp, HarfBuzzSharp),
are still taken from the pre-built NuGet packages.

The build follows the build script of Avalonia (nukebuild): the
projects are packed in intermediate NuGet packages, then the build
script merges them in the Avalonia package, merges the dependencies of
its MSBuild tasks assembly in it, and generates its reference
assemblies. The resulting NuGet packages have the same content as the
pre-built ones. Only the Avalonia package is merged, as the Windows
packages are not built.

The two Git submodules needed by the build (XamlX and Avalonia.DBus)
are downloaded as extra downloads. The build also needs many NuGet
packages: they are all downloaded, and checked with the SHA-512 hashes
published by nuget.org, by Buildroot, and are the only package source of
the build, so that it doesn't need the network.

Building from source allows to patch Avalonia: add the fix of mmap()
on 32-bit musl, so that Avalonia is available on ARM with musl, built
from source. The pre-built variant stays unavailable there.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v6 -> v7:
- new patch
---
 package/dotnet/avalonia-bin/avalonia-bin.mk   |   1 +
 ...ftruncate-offset-size-on-32-bit-musl.patch | 264 +++++++++++++++
 package/dotnet/avalonia-src/avalonia-src.hash | 149 +++++++++
 package/dotnet/avalonia-src/avalonia-src.mk   | 302 ++++++++++++++++++
 package/dotnet/avalonia-src/numerge.json      |  38 +++
 package/dotnet/avalonia/Config.in             |  38 ++-
 6 files changed, 782 insertions(+), 10 deletions(-)
 create mode 100644 package/dotnet/avalonia-src/0001-Fix-mmap-ftruncate-offset-size-on-32-bit-musl.patch
 create mode 100644 package/dotnet/avalonia-src/avalonia-src.hash
 create mode 100644 package/dotnet/avalonia-src/avalonia-src.mk
 create mode 100644 package/dotnet/avalonia-src/numerge.json

diff --git a/package/dotnet/avalonia-bin/avalonia-bin.mk b/package/dotnet/avalonia-bin/avalonia-bin.mk
index a1770fff59..a971628087 100644
--- a/package/dotnet/avalonia-bin/avalonia-bin.mk
+++ b/package/dotnet/avalonia-bin/avalonia-bin.mk
@@ -4,6 +4,7 @@
 #
 ################################################################################
 
+# Keep in sync with avalonia-src
 AVALONIA_BIN_VERSION = 12.2.1
 AVALONIA_BIN_SITE = $(AVALONIA_NUGET_SITE)/avalonia/$(AVALONIA_BIN_VERSION)
 AVALONIA_BIN_SOURCE = avalonia.$(AVALONIA_BIN_VERSION).nupkg
diff --git a/package/dotnet/avalonia-src/0001-Fix-mmap-ftruncate-offset-size-on-32-bit-musl.patch b/package/dotnet/avalonia-src/0001-Fix-mmap-ftruncate-offset-size-on-32-bit-musl.patch
new file mode 100644
index 0000000000..71dde4645a
--- /dev/null
+++ b/package/dotnet/avalonia-src/0001-Fix-mmap-ftruncate-offset-size-on-32-bit-musl.patch
@@ -0,0 +1,264 @@
+From 27e9ba447c6df52c89ca4cd6e03d1d2dea6e406e Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 7 Dec 2026 15:44:34 +0100
+Subject: [PATCH] Fix mmap()/ftruncate() offset size on 32-bit musl
+
+off_t is always 64 bits wide on musl, which doesn't export mmap64() nor
+ftruncate64(), so on 32-bit musl targets the pointer-sized offset shifted
+the following arguments and the calls failed with EINVAL. Add an internal
+helper that picks the right ABI and use it for all mmap()/ftruncate()
+P/Invokes (UnmanagedBlob, LinuxFramebuffer, Wayland).
+
+Assisted-by: Claude Fable 5.2
+Upstream: https://github.com/AvaloniaUI/Avalonia/pull/23135
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ .../Platform/Internal/UnixLargeFileMethods.cs | 81 +++++++++++++++++++
+ .../Platform/Internal/UnmanagedBlob.cs        |  4 +-
+ .../Server/Interop/UnsafeNativeMethods.cs     |  7 --
+ .../Rendering/WaylandDmabufFeedback.cs        |  3 +-
+ .../Transient/Rendering/WaylandFramebuffer.cs |  5 +-
+ src/Avalonia.Wayland/XkbCommonKeymap.cs       |  5 +-
+ .../NativeUnsafeMethods.cs                    |  3 -
+ .../Output/FbdevOutput.cs                     |  5 +-
+ 8 files changed, 93 insertions(+), 20 deletions(-)
+ create mode 100644 src/Avalonia.Base/Platform/Internal/UnixLargeFileMethods.cs
+
+diff --git a/src/Avalonia.Base/Platform/Internal/UnixLargeFileMethods.cs b/src/Avalonia.Base/Platform/Internal/UnixLargeFileMethods.cs
+new file mode 100644
+index 000000000..4fd2ac436
+--- /dev/null
++++ b/src/Avalonia.Base/Platform/Internal/UnixLargeFileMethods.cs
+@@ -0,0 +1,81 @@
++using System;
++using System.Runtime.InteropServices;
++
++namespace Avalonia.Platform.Internal;
++
++/// <summary>
++/// libc functions with an off_t argument, that has a different size depending on the C library.
++/// </summary>
++/// <remarks>
++/// off_t has the size of a pointer on 64-bit platforms. On 32-bit platforms, it's 32 bits wide
++/// with glibc (unless _FILE_OFFSET_BITS=64 is defined, which makes mmap() an alias of mmap64()),
++/// but always 64 bits wide with musl, which doesn't export the *64() functions. Passing an off_t
++/// of the wrong size shifts the next arguments, and the functions then fail with EINVAL.
++///
++/// Runtime marshalling is disabled, so errno must be read with Marshal.GetLastSystemError().
++/// </remarks>
++internal static class UnixLargeFileMethods
++{
++    [DllImport("libc", EntryPoint = "mmap")]
++    private static extern IntPtr mmap_native(IntPtr addr, IntPtr length, int prot, int flags, int fd, IntPtr offset);
++
++    [DllImport("libc", EntryPoint = "mmap64")]
++    private static extern IntPtr mmap64_native(IntPtr addr, IntPtr length, int prot, int flags, int fd, long offset);
++
++    [DllImport("libc", EntryPoint = "mmap")]
++    private static extern IntPtr mmap_off64_native(IntPtr addr, IntPtr length, int prot, int flags, int fd, long offset);
++
++    [DllImport("libc", EntryPoint = "ftruncate")]
++    private static extern int ftruncate_native(int fd, IntPtr length);
++
++    [DllImport("libc", EntryPoint = "ftruncate64")]
++    private static extern int ftruncate64_native(int fd, long length);
++
++    [DllImport("libc", EntryPoint = "ftruncate")]
++    private static extern int ftruncate_off64_native(int fd, long length);
++
++    private static bool s_noMmap64;
++    private static bool s_noFtruncate64;
++
++    public static IntPtr mmap(IntPtr addr, IntPtr length, int prot, int flags, int fd, long offset)
++    {
++        if (IntPtr.Size == 8)
++            return mmap_native(addr, length, prot, flags, fd, new IntPtr(offset));
++
++        if (!s_noMmap64)
++        {
++            try
++            {
++                return mmap64_native(addr, length, prot, flags, fd, offset);
++            }
++            catch (EntryPointNotFoundException)
++            {
++                // musl: off_t is 64 bits wide
++                s_noMmap64 = true;
++            }
++        }
++
++        return mmap_off64_native(addr, length, prot, flags, fd, offset);
++    }
++
++    public static int ftruncate(int fd, long length)
++    {
++        if (IntPtr.Size == 8)
++            return ftruncate_native(fd, new IntPtr(length));
++
++        if (!s_noFtruncate64)
++        {
++            try
++            {
++                return ftruncate64_native(fd, length);
++            }
++            catch (EntryPointNotFoundException)
++            {
++                // musl: off_t is 64 bits wide
++                s_noFtruncate64 = true;
++            }
++        }
++
++        return ftruncate_off64_native(fd, length);
++    }
++}
+diff --git a/src/Avalonia.Base/Platform/Internal/UnmanagedBlob.cs b/src/Avalonia.Base/Platform/Internal/UnmanagedBlob.cs
+index a1296c2ee..31d0f9bbb 100644
+--- a/src/Avalonia.Base/Platform/Internal/UnmanagedBlob.cs
++++ b/src/Avalonia.Base/Platform/Internal/UnmanagedBlob.cs
+@@ -108,8 +108,6 @@ public void Dispose()
+     public int Size { get; private set; }
+     public bool IsDisposed { get; private set; }
+ 
+-    [DllImport("libc")]
+-    private static extern IntPtr mmap(IntPtr addr, IntPtr length, int prot, int flags, int fd, IntPtr offset);
+     [DllImport("libc")]
+     private static extern int munmap(IntPtr addr, IntPtr length);
+ 
+@@ -122,7 +120,7 @@ private IntPtr Alloc(int size)
+         }
+         else
+         {
+-            var rv = mmap(IntPtr.Zero, new IntPtr(size), 3, 0x22, -1, IntPtr.Zero);
++            var rv = UnixLargeFileMethods.mmap(IntPtr.Zero, new IntPtr(size), 3, 0x22, -1, 0);
+             if (rv.ToInt64() == -1 || (ulong)rv.ToInt64() == 0xffffffff)
+             {
+                 var errno = Marshal.GetLastSystemError();
+diff --git a/src/Avalonia.Wayland/Server/Interop/UnsafeNativeMethods.cs b/src/Avalonia.Wayland/Server/Interop/UnsafeNativeMethods.cs
+index d349bd2ec..9674f9395 100644
+--- a/src/Avalonia.Wayland/Server/Interop/UnsafeNativeMethods.cs
++++ b/src/Avalonia.Wayland/Server/Interop/UnsafeNativeMethods.cs
+@@ -63,16 +63,9 @@ public enum Errno
+     [DllImport("libc")]
+     public static extern int memfd_create(string name, uint flags);
+     
+-    [DllImport("libc", SetLastError = true)]
+-    public static extern int ftruncate(int fd, IntPtr length);
+-
+     [DllImport("libc")]
+     public static extern void close(int fd);
+     
+-    [DllImport("libc", EntryPoint = "mmap", SetLastError = true)]
+-    public static extern IntPtr mmap(IntPtr addr, IntPtr length, int prot, int flags,
+-        int fd, IntPtr offset);
+-    
+     [DllImport("libc", EntryPoint = "munmap", SetLastError = true)]
+     public static extern int munmap(IntPtr addr, IntPtr length);
+ 
+diff --git a/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandDmabufFeedback.cs b/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandDmabufFeedback.cs
+index 6339c54d0..cc713c2cc 100644
+--- a/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandDmabufFeedback.cs
++++ b/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandDmabufFeedback.cs
+@@ -1,6 +1,7 @@
+ using System;
+ using System.Collections.Generic;
+ using System.Runtime.InteropServices;
++using Avalonia.Platform.Internal;
+ using Avalonia.SourceGenerator;
+ using NWayland;
+ using NWayland.Protocols.LinuxDmabufV1;
+@@ -53,7 +54,7 @@ protected override void FormatTable(ZwpLinuxDmabufFeedbackV1 eventSender, Waylan
+         {
+             var rawFd = fd.Consume();
+             var length = (IntPtr)size;
+-            var map = mmap(IntPtr.Zero, length, PROT_READ, MAP_PRIVATE, rawFd, IntPtr.Zero);
++            var map = UnixLargeFileMethods.mmap(IntPtr.Zero, length, PROT_READ, MAP_PRIVATE, rawFd, 0);
+             if (map == (IntPtr)(-1))
+             {
+                 close(rawFd);
+diff --git a/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandFramebuffer.cs b/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandFramebuffer.cs
+index 99dbb971e..e73d9431f 100644
+--- a/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandFramebuffer.cs
++++ b/src/Avalonia.Wayland/Server/Transient/Rendering/WaylandFramebuffer.cs
+@@ -1,6 +1,7 @@
+ using System;
+ using System.Runtime.InteropServices;
+ using Avalonia.Platform;
++using Avalonia.Platform.Internal;
+ using Avalonia.Platform.Surfaces;
+ using NWayland.Protocols.Wayland;
+ using static Avalonia.Wayland.Server.Interop.UnsafeNativeMethods;
+@@ -55,9 +56,9 @@ public ILockedFramebuffer Lock(IRenderTarget.RenderTargetSceneInfo sceneInfo, ou
+             var fd = memfd_create("avalonia-wayland-framebuffer", MFD_CLOEXEC);
+             IntPtr map;
+             if (fd == -1
+-                || ftruncate(fd, bufferLen) != 0
++                || UnixLargeFileMethods.ftruncate(fd, bufferLen) != 0
+                 || new IntPtr(-1) == (map =
+-                    mmap(IntPtr.Zero, bufferLen, PROT_READ | PROT_WRITE, MAP_SHARED, fd, IntPtr.Zero)))
++                    UnixLargeFileMethods.mmap(IntPtr.Zero, bufferLen, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0)))
+             {
+                 close(fd);
+                 throw new OutOfMemoryException("Unable to allocate framebuffer");
+diff --git a/src/Avalonia.Wayland/XkbCommonKeymap.cs b/src/Avalonia.Wayland/XkbCommonKeymap.cs
+index 945623136..15b34ec38 100644
+--- a/src/Avalonia.Wayland/XkbCommonKeymap.cs
++++ b/src/Avalonia.Wayland/XkbCommonKeymap.cs
+@@ -1,5 +1,6 @@
+ using System;
+ using System.Text;
++using Avalonia.Platform.Internal;
+ using Avalonia.Wayland.Server.Interop;
+ using static Avalonia.Wayland.Server.Interop.XkbCommonNativeMethods;
+ 
+@@ -16,8 +17,8 @@ sealed unsafe class XkbCommonKeymap : IDisposable
+ 
+     public XkbCommonKeymap(XkbContext context, int fd, uint size)
+     {
+-        var mapped = UnsafeNativeMethods.mmap(
+-            IntPtr.Zero, (IntPtr)size, PROT_READ, MAP_PRIVATE, fd, IntPtr.Zero);
++        var mapped = UnixLargeFileMethods.mmap(
++            IntPtr.Zero, (IntPtr)size, PROT_READ, MAP_PRIVATE, fd, 0);
+         UnsafeNativeMethods.close(fd);
+ 
+         if (mapped == IntPtr.Zero || mapped == new IntPtr(-1))
+diff --git a/src/Linux/Avalonia.LinuxFramebuffer/NativeUnsafeMethods.cs b/src/Linux/Avalonia.LinuxFramebuffer/NativeUnsafeMethods.cs
+index f6aeb3e6f..f58c081f0 100644
+--- a/src/Linux/Avalonia.LinuxFramebuffer/NativeUnsafeMethods.cs
++++ b/src/Linux/Avalonia.LinuxFramebuffer/NativeUnsafeMethods.cs
+@@ -21,9 +21,6 @@ unsafe class NativeUnsafeMethods
+         [DllImport("libc", EntryPoint = "ioctl", SetLastError = true)]
+         public static extern int ioctl(int fd, FbIoCtl code, void* arg);
+ 
+-        [DllImport("libc", EntryPoint = "mmap", SetLastError = true)]
+-        public static extern IntPtr mmap(IntPtr addr, IntPtr length, int prot, int flags,
+-                  int fd, IntPtr offset);
+         [DllImport("libc", EntryPoint = "munmap", SetLastError = true)]
+         public static extern int munmap(IntPtr addr, IntPtr length);
+ 
+diff --git a/src/Linux/Avalonia.LinuxFramebuffer/Output/FbdevOutput.cs b/src/Linux/Avalonia.LinuxFramebuffer/Output/FbdevOutput.cs
+index b3527e77e..78e863d25 100644
+--- a/src/Linux/Avalonia.LinuxFramebuffer/Output/FbdevOutput.cs
++++ b/src/Linux/Avalonia.LinuxFramebuffer/Output/FbdevOutput.cs
+@@ -5,6 +5,7 @@
+ using Avalonia.Platform.Surfaces;
+ using Avalonia.LinuxFramebuffer.Output;
+ using Avalonia.Platform;
++using Avalonia.Platform.Internal;
+ 
+ namespace Avalonia.LinuxFramebuffer
+ {
+@@ -98,9 +99,9 @@ void Init(PixelFormat? format)
+                     throw new Exception("FBIOGET_FSCREENINFO error: " + Marshal.GetLastWin32Error());
+ 
+             _mappedLength = new IntPtr(_fixedInfo.line_length * _varInfo.yres);
+-            _mappedAddress = NativeUnsafeMethods.mmap(IntPtr.Zero, _mappedLength, 3, 1, _fd, IntPtr.Zero);
++            _mappedAddress = UnixLargeFileMethods.mmap(IntPtr.Zero, _mappedLength, 3, 1, _fd, 0);
+             if (_mappedAddress == new IntPtr(-1))
+-                throw new Exception($"Unable to mmap {_mappedLength} bytes, error {Marshal.GetLastWin32Error()}");
++                throw new Exception($"Unable to mmap {_mappedLength} bytes, error {Marshal.GetLastSystemError()}");
+             fixed (fb_fix_screeninfo* pnfo = &_fixedInfo)
+             {
+                 int idlen;
+-- 
+2.47.3
+
diff --git a/package/dotnet/avalonia-src/avalonia-src.hash b/package/dotnet/avalonia-src/avalonia-src.hash
new file mode 100644
index 0000000000..8f7598ede1
--- /dev/null
+++ b/package/dotnet/avalonia-src/avalonia-src.hash
@@ -0,0 +1,149 @@
+# Locally computed
+sha256  cba0de524a57057d179fbafaa07f917cb4ebf00495ae38cd4bb3e4d6d77699b4  avalonia-src-12.2.1.tar.gz
+sha256  0f978b894522a92e90370411342657b9a4bc9c6d8a1fe9d624c13a81559d62b3  XamlX-f28a1415b91e1161e78f3caeee4705ba38e4f730.tar.gz
+sha256  16aa20730169f3a3fb6358b974d9024b88a0b3d74d8cce480128bb21f9a99638  Avalonia.DBus-cada3ecfc153a9efbc8d64f530136d737c1a7eec.tar.gz
+sha256  213814d306090074d234d760239ff0f67eb9b8d20eefb4d5631bb39dbe0b769b  licence.md
+sha256  89101e35a8c66fd4d6dffc1763259161d35cb564c169714ec227a768c89f2938  LICENSE.txt
+sha256  21504c46c4c58aa64c1055bd2dcbc5f9a136b4b8c412ed3cc6740e22c5b127f5  THIRD-PARTY-NOTICES.txt
+
+# From nuget.org: packageHash of the catalog entry of each package,
+# https://api.nuget.org/v3/registration5-gz-semver2/<id>/<version>.json
+sha512  4e509cf39b24557e226e181f5823bdecc9a48b927c16c4ae96e670a2f84a79d08a32dbc4e216aa2a2ecd0124e85466b8b5f540a81371356ca6c06dc56d403a50  avalonia.buildservices.12.0.0.nupkg
+sha512  cd36df144466f2e9eb58310d6f6956c78df75a498106ec16914ece9424dd4d94b47e5c79486c80c6dd9e37e6f7008664592eb7d873ac61c4a2d1509c5fbdf731  azure.core.1.46.2.nupkg
+sha512  6433de422305629b9f2d9c40074911149a1a9cbf35d21c4dbe83186fd82661a2b665942d967a54273a0052188a63ff53a99ccce55053d8d51b274447f3ea9a5e  azure.core.1.50.0.nupkg
+sha512  37c481bd4b75dfc3774d2b8da5001fa8306130b26eac0884a7c4a8bc28f80d7282d371cb1d841676ba1b2a9da914cd2b35d692b9923053c108159cc77ba7e287  azure.identity.1.17.1.nupkg
+sha512  19c51250096b48c41d406036b08effbb6b9e2740493a8e4544982c4fbf00a0ca1a89259139adfdb113a483f8ad9ca980a928eab5b557b509c64000577b4d782e  azure.security.keyvault.certificates.4.8.0.nupkg
+sha512  9972a0674ae405448b4c14b5700bcff6fc4acf9527ff3c39551e3e3c2f0ec15676aec96786d792834499915191e02b1dd1dec13a1cc63ad1fe33bd0d1f3e3a49  azure.security.keyvault.keys.4.8.0.nupkg
+sha512  9695bc30931925d19515bb6ce066eab048731c8697ae25906fa2ec7437f2d33b55ae7e638a9735972c6e8764eede657ac381e75643ab98367d35db8e31835196  azure.security.keyvault.secrets.4.8.0.nupkg
+sha512  12fcd681f3bf79d05fa4915e4485c7f9750c1528225ed917563ab3a0bdae195a47c3bf2e6b6fd3e0fba08670d70927a9a3192fae50c46c375d0419dd3d0b0dfc  dotnet-ilrepack.2.0.44.nupkg
+sha512  43b301ae39e3b3a85285c35f7bdaf4055701fd2787b230df5b14c37538007481fec38d9dd07768a0d01c60da9056a87bdf8a5352214c7122ed7109282e62dc20  glob.1.1.9.nupkg
+sha512  8493b36e88beedfc80e12f13e3b986fb1e5560c4c8df86e672c1cad24a623fa36adc9a1a82f566fda3784f7a2d58975d10273ea65b7bcb119afc126b11a452c8  harfbuzzsharp.8.3.1.3.nupkg
+sha512  c413a4244f1fcf0caddd8e039f7e96324cee45ec0970aae23fc324bf40a8808c5fcf9e2b386be5a920f95e37cc2ee03a68d3dd7092fb9091c155e52a729ac8d7  harfbuzzsharp.nativeassets.linux.8.3.1.3.nupkg
+sha512  64222e104f945cc284c08fd98feaa4dbb355b92990eb77858d4179ab6ea112d1e6a127198075e9274745044fd41e99f691c4c68a138ddfd438c5ebdbb0571602  harfbuzzsharp.nativeassets.macos.8.3.1.3.nupkg
+sha512  a7991dc993e42ef2e10785d41193cdd731c03c135e8db4c09cb493a3d364a634a07f47ab035cb63ada41e643ff089cd461f1ab5844402f4cd30eecd3ad68b200  harfbuzzsharp.nativeassets.webassembly.8.3.1.3.nupkg
+sha512  156ab246a79aeb509672b10c109a1fa29e59b3ad1eb9713ac331e2f11b6bac4b7a96bcb765a8e2da4d3f59bb54d5b648e870aeae4d22543baca28b17cb046fcf  harfbuzzsharp.nativeassets.win32.8.3.1.3.nupkg
+sha512  cb3a8653f1ca34b67d52fafa92f49cdf0615fd2e4efc8be4948516e5617b32e8af18b63cc12e486672cf92dec3d4a5bc12dd849e5d08dcbce0daf196336e17b3  humanizer.core.2.14.1.nupkg
+sha512  792fc58e1afc31f0c45114085eba50b7b40acf12de9d55feacbcb534076bb31cd328ff9550bedb9e887bdfee24e1f83198ee70a9a1603e6025b4f28de614d99e  jetbrains.annotations.2025.2.2.nupkg
+sha512  e8636fd1c790fc830738e926a0d2ebdf487b8d9e66357975d09a20db6ce2cee7ede64e4beb61f475d242ca924d6d0958ec4fc62735266662d2fc246b5ca4cf37  matkoch.microsoft.visualstudio.solutionpersistence.1.0.61.nupkg
+sha512  9f257d7c1ba02074d9cbbee163f5bdaf8e400ea69c71067be9ea2b128cc6cd1e76655d298038b6219c3a0c9831b4f6fe14e3c704440f42f1b9c7b60acd5318d5  microcom.runtime.0.11.7.nupkg
+sha512  dd497bfad0c65e54a4f78d2a1644f3d0854d4cd01dd83ba506f8d5d53635e28152c7c13210dd5dd3985780aab146a7620de3ebaead8ef12c6f87088676c2157f  microsoft.applicationinsights.2.23.0.nupkg
+sha512  ae60de5b1b1bd8e417d0221f7972f970e6a5c7ff85fcfa2a5d661249a6d3c36bf1bbbbf28cdb7292ff071bf8628d45277c11ac18ddc3653c77309dd76ddf7651  microsoft.aspnetcore.app.ref.10.0.16.nupkg
+sha512  53cadad68fe2f927dbdd0177d3f7f930a7dced45729a692151debb503c5dc7672a65d32b5f898a4bba27831de66d1426957d58367c94696f483ad8defd84ee9b  microsoft.aspnetcore.app.ref.8.0.34.nupkg
+sha512  79cb0773d94465924cee4e471d90353d5d8df842c46ab2c572cb15d9b9fb5d0209a1a88d64392995335c5fe54a00d7c3194440b84c95142711bbb685cb5e9552  microsoft.bcl.asyncinterfaces.8.0.0.nupkg
+sha512  6d8a7692c491e6e07ac6a39ae0dc83da004e785adcda7f05016a21efcd4c34c0dc3e3935cac0fb0cda6feebeec40e5df745253e85fecc97edf37896652c9fe45  microsoft.bcl.asyncinterfaces.9.0.0.nupkg
+sha512  feb4444f702d1005132850dba0abe9fc64c3c46c14ed50417f068a799b731a0fa9caa61dbdab07791dc4453ba8c52ae026a9eed49db7c5de07e3cd488891619c  microsoft.build.18.0.2.nupkg
+sha512  b7d1b538664c0c208610b5f9a5632f08b4ba0a9567a7ca9c35eec86097ff43bcb55d86d272dc2ab1e83ba39031d581c411a80947ffa441bc9a19ba0b0fc4dd43  microsoft.build.framework.15.1.548.nupkg
+sha512  7265e81a770022b0d982ed0dba6b572524c82eff4d1d4dac3e1ae591c91e7cc2b55c2b8952bbc2955c649af403a6f9b8b022b0485a255b601a9c608b349eb10f  microsoft.build.framework.18.0.2.nupkg
+sha512  65fdb0d29466054eb10733cd1c28b8107c2030f8e6a2b0dcbf07be842407a17c7233643d51138ab0fb6d6d05d1e13b06a5553e9b418bc79dba667ce6f3b150d4  microsoft.build.locator.1.7.8.nupkg
+sha512  0bad2366be6400bc8c968c828686b107580b37a22dd03aff7bf11e3e483dfcf199d16d43134b019b042136a972aa083dce7a2321561757cb002f71091cbe76eb  microsoft.build.tasks.core.18.0.2.nupkg
+sha512  e1fe4348f37f9cbc8675d3b1d84b6b8f2e365c543db56789f25c09affb4b968465fd84734f5915fb5b71c1115795abfd57ddf030e52bc0c42aa67775df549bfb  microsoft.build.utilities.core.18.0.2.nupkg
+sha512  b4ff522f32caef65c2131961f0a5dfaca6d4eb272664bdc4c4697f6b7325ecb372d9469a9bb8058e3526773c936243174f27240871e9cf1edb0fa04cba687c06  microsoft.codeanalysis.analyzers.3.11.0.nupkg
+sha512  93d008cceaed71956aafdfa599c116d2f63cd1e9b25f1e4907fef9ecad07505f7a19e51e8930fe7633a5145db2ee4e173d9a36d0baeee2d0e0428b3e54a06bd3  microsoft.codeanalysis.common.4.14.0.nupkg
+sha512  92a4b6362855bcd407c732de3edc988a2266173a183bd5a6e3a3bd0e17d480821fe4dc136ef4b2eba915f4433ea801e61a98bbcd0cb8c3c254e831673e50324c  microsoft.codeanalysis.csharp.4.14.0.nupkg
+sha512  bd784dc90934ed31e8487cecbbf7cce3cb45147600650ba67d3eee0c9b8bff964ee0246024af59afa50e24ec17d437fc37ffe544c7b2998c93faa8809a75a260  microsoft.codeanalysis.visualbasic.4.14.0.nupkg
+sha512  9bf73e15604daff260098449fe3875e14f6802d3f11d38038ae8dbfb5f501b5000dca30d65e77e510e753d149a3adf426c8a0cb9b669d809143127a2a33e041d  microsoft.codeanalysis.workspaces.common.4.14.0.nupkg
+sha512  ba1960ef110ac7387a2a06eefc02c59ce57b0fe58b3e0cccb79b1c8f2150105c5d1f4b65e0ed95ff50d70f28142917c6a735b83f4e5406bb1d8f9dd1f9635d7d  microsoft.extensions.dependencyinjection.abstractions.8.0.2.nupkg
+sha512  c6fdc378e119e113beb187647b18aec0c71d9a47ab5b975e849722861b2dca234f461d4f87b0ee07d2c8d5aef8125aa37de27bbd6e1b77c2ddace4ad887b5660  microsoft.extensions.dependencymodel.10.0.0.nupkg
+sha512  e689ec1e2cb9d2fafa9fd9f6ab861a0895aa9a1cbc9fb37e9dd856c8d1709004eb1455e64570b51013be88b60e9ae0c44f8f853932d9cdeab33ddb42fcec199b  microsoft.extensions.logging.abstractions.8.0.3.nupkg
+sha512  b3f2815aa03f1efbff784738afdaf988c5fe92d659771dda4e6ea8aa79f8088e908e378efa1323ad5a06722510ea3a33acfa126ad5cb5bc3bde6adab011f689e  microsoft.identity.client.4.78.0.nupkg
+sha512  8720873d6edc4faaf8ccd2d468d91b4cc8fbbbab8e3c304e9bdf640d76ab7849ff2315e8f0eb008b77d51d88c4e1677c5b9e5b50c94511c5aabbf37d3b2726d2  microsoft.identity.client.extensions.msal.4.78.0.nupkg
+sha512  175ef8bf78b63f3c327e680d5cf7721d74f29e96460e686b22b4e67c264fb036a7a9bea1473f4a5b487337ab7a560c861b51ed1aa744777f303362262b01a8b4  microsoft.identitymodel.abstractions.8.14.0.nupkg
+sha512  b2023cadc3f15cb00e3884aa214f9d91ea67a0871b95733c273b630c47976aecc1614e426b7a0ac4f39ecd9a9a77f4261ab8c5852e430b8dab3626ac8ce07caa  microsoft.net.illink.tasks.10.0.16.nupkg
+sha512  9489c7be236e60d061b6b7554a5daa84bfdf92bed679ba8e5b2df8e4a07fd13d8a040d3414329b2cbac18c55419c39a2a7ef62171d104b0a44ed0594d8b42b79  microsoft.net.illink.tasks.8.0.34.nupkg
+sha512  b3d072c058112a13d5e4ec98dadd843105dfa03aef6121335f86c7696919fcfc18267c5bc662c4a80fdd87c310da650eab8f2c1abde16e48278216501de65ced  microsoft.net.stringtools.18.0.2.nupkg
+sha512  8154862f244c85d6b27d1beb886cba0c66dd55d73706af7033109f3e094007ad41ad4dfba3a6cc08e5355bb044d83c7ec1a2bda10fc62d71bd7d3c7f5ad2b560  microsoft.netcore.app.ref.10.0.16.nupkg
+sha512  40ba6ce3628f373285d413ea5c32660ac52522641bbd73ace09f5968a24f00e19a1f726cd0c09a967ab6d771eef77fa67a2888bb51a76a37c325bf4460e90166  microsoft.netcore.app.ref.8.0.34.nupkg
+sha512  5f3622dafd8fe8f3406c7a7ee506a7363c9955b28819ae1f2b067c38eae7ab6e620eb63442929b967c94fc511e47a2b7547ab62b6f1aafe37daa222499c9bb19  microsoft.netcore.platforms.1.0.1.nupkg
+sha512  6bf892c274596fe2c7164e3d8503b24e187f64d0b7bec6d9b05eb95f04086fceb7a85ea6b2685d42dc465c52f6f0e6f636c0b3fddac48f6f0125dfd83e92d106  microsoft.netcore.platforms.1.1.0.nupkg
+sha512  6ed8e75f945a18651066fe9ee31cf6c8257a5974340fe4d262438903c4959a479f4a515a4d1389e6d3d3ab34f09a3c7bc2009aada2e8a7f697b6655a82d3bfc9  microsoft.netcore.targets.1.0.1.nupkg
+sha512  1c5932246b23c9f317690a25ce3e1416d168d885871063d2f604cf997ed9e99d41bccdd0e22d4be6e4a5ea729d06bd92cc543686dbbd75ab0199db60e0912fb4  mono.cecil.0.11.6.nupkg
+sha512  65123df64d6fd2842430fc8eea1cb9ce451f91cf5aa8599c2d7e1f46d10a4b4a5b54680f550c35c225a0ea5d3ad0dc4332aadb323932bdf1c8c477d6c3238f51  namotion.reflection.3.4.3.nupkg
+sha512  e78f0cea69c14895b1b089644077dbce8631a626055d96522f4d29e061d8bfc3e48aa1419e74faf265b998612c03f721f5f0cef4690f824150a5689764dee601  netstandard.library.2.0.3.nupkg
+sha512  99b252bc77d1c5f5f7b51fd4ea7d5653e9961d7b3061cf9207f8643a9c7cc9965eebc84d6467f2989bb4723b1a244915cc232a78f894e8b748ca882a7c89fb92  newtonsoft.json.13.0.3.nupkg
+sha512  6d1faff84ff227a83b195dae5f0d8ead44a36187e32e438b0bc243e24092db79ac2daa672ad7493c1240ef97f01c7fbe12b21f7de22acd82132f102eaf82805c  newtonsoft.json.13.0.4.nupkg
+sha512  e24855a636bee193297f40d23586a8da30217018948f03f4b21717959fb2c06283b00799c599b9ec43345496bf1e10a78a3e0a6b101e8319ed88e87fb6e712bd  njsonschema.11.5.2.nupkg
+sha512  16b5717e3ff35c3cff7785fd50919a8604099480a79ba4e5b955d448694d570a7a02a5c9abbd4a68148be07b4c1216c2e06a772695aab615a4e9d0ac7024117a  njsonschema.annotations.11.5.2.nupkg
+sha512  237236d5c3bdef9bfb52f120ffb0f270acb740bf998e4deb08a3f65b278e5ab6ebcc77dfd9cfdf7b810a2d03648a76a0e2739dc232c0eb78dd45316d24140d1a  njsonschema.newtonsoftjson.11.5.2.nupkg
+sha512  17318e3be3b92449bc0b15c727d48a6ebde9dc88c7bf5f9ac62aaf819d7ed19bd6118e7a150ce1ea463b21093f218c55e6cce5b0937ba049e7e851acf305668d  nuget.common.7.9.0.nupkg
+sha512  fae26e66b570cb43d3508a8742af185b942e42159ab846a34d6fad7f396105b18e7b7e36fdbbb9c78fb493c50c445bae6597c7444a399a19d57b73f9b19f5f7b  nuget.configuration.7.9.0.nupkg
+sha512  4ece4b1781baeb1eca7ed96a1252e6bdf86ca03fc8e97b4d44bca7f65b7fb71c22402d1b86d602dff6aead70115896dcbe882bffeaafa16e4962d977d9e39b75  nuget.frameworks.7.9.0.nupkg
+sha512  d912fed3ea01dbad36eca18b96f9608c9e7fef0ae394323a5e29009d1fadbf5083b5a23b24e17acbfc3a1070fa7e6470136b449cc18f8fd19f586795cf72e128  nuget.packaging.6.12.1.nupkg
+sha512  6cfef7460354b5d95f2f127b2f99ed54845c59ffa2362e841ac959e92b047b3138b0b36935797fd1d2843acc71fd0449011cbe8dfa5ad7ed5d1b146290ccd4e7  nuget.packaging.7.9.0.nupkg
+sha512  d59b6f8eb191b8cc1f1f02ebd0d0a66d562e6e05202b3444dc102f2e3d385fd3239ebce0488e3d19105fc1a85416b6733e4132026b48d9159913946d66c45cb0  nuget.protocol.7.9.0.nupkg
+sha512  09d09dd1fdb2e02d47cb5f3e5ea618dfe8563bb0cccf27b8f68686ac818adbf74a3e401e1729741629e9590e2347293a1394c05ab0ad1c29e049c29c3ab607e9  nuget.versioning.7.9.0.nupkg
+sha512  ec52a0a8e7481da32d45503ec3d2def8da3ffaee6ba63a82100d0e89a2dda1ea5c7c90ef8f8f3322dae89aa51fcb4ee9f51024a3715babd3f43e0ab9b080527e  nuke.build.10.1.0.nupkg
+sha512  2162d6fbff34389981262d8f7ea5c6c3abbf984a8e8baea0fc6429fdd662f3ec24e7f1c266807707951f99e2631353862100df21734b83e1a680a71fdbea2529  nuke.build.shared.10.1.0.nupkg
+sha512  a516bbb78c45cc61c0745896f08b6b344a6c6fbb2e269afeb0fe73aac5aaf60fc1a64360f9988ea18a342385e17a477a019950877326de86858fac5a91290728  nuke.common.10.1.0.nupkg
+sha512  aa8f360f48f62c431c9ca6b4e685a42f2f62eb7d83c4f0b520cd5ee75a5b4e1afc097800bf58e1a822d34f86c9e78da94f3301c84fb5b4c50fd3a5178a96b99d  nuke.projectmodel.10.1.0.nupkg
+sha512  0a0cdd23b9ebce1c180edf480da67c5a23ca0de950782cca0fffe6f3e9ade360ebb29c1ca045d58d43e231135c5d9cd25b4eb7f763f878ce7606791e282a4c16  nuke.solutionmodel.10.1.0.nupkg
+sha512  b042d221fb277580d09f441a612b1bd6ca99a0ecf2df5efc66559eaab4ffda9b96729fe51789d0a46275055c37bf7e16e1bce5b6799868f16165c2f85f2a7c62  nuke.tooling.10.1.0.nupkg
+sha512  ffb72f5655177cd37dadffe555f226b4b2a2306180067ae536c8efbbd3f9c9833f50a1c266b8704e3c2373250aff82399137b2189a0985ca37130a0cbf71e647  nuke.utilities.10.1.0.nupkg
+sha512  2d41e8137d1bbd0e8f88007f525e733d8ea0566b2ced6d763ecca56a6118f68ed9e6a990fdf3983da71aab89775751c4b8db2b450657f36916cb49b96859135b  nuke.utilities.io.compression.10.1.0.nupkg
+sha512  a6cc28185b7eee750de702e41fc6d89b09c76ca6bc579447e5e717349b63847313382c699cae7b64b15dbd85f9e532f6f62136aba21fb676f1c6ca79a36f6bb6  nuke.utilities.io.globbing.10.1.0.nupkg
+sha512  362366321bf5fd9425a117c3b84a941bf0ed1d62bd878562c01187b549cfd28647f0b462b66855628c547d6c760aa5a9cc01dd3406d7430ebb69d762a7549e1e  nuke.utilities.net.10.1.0.nupkg
+sha512  0ff949d9c589f24122258fac32cbf96591ea32bd9fbacc937c410e7060e903b09862be5685aa57d2fc269daa154df24f2325a9f5102e6e67d80e8d0c391176c8  nuke.utilities.text.json.10.1.0.nupkg
+sha512  7d29147572f0461addfb78d7210d6ccf83973d9474a3015abd39e3e76f1236cf49d743699b2b9ab69f5c528c951affded2cfc854c03828dd1bca7109044211b5  nuke.utilities.text.yaml.10.1.0.nupkg
+sha512  f0430c1446ba98cda515a3dafcba414dd59bffa17ab0b0af815627bcc5f93d73c8ad6b306c0bd9f8ddf48cd765c9ba2a5182388bbe537194a8f83ae16d112de6  numerge.1.0.0.nupkg
+sha512  6ef25f9562de471ff0a7f98b8b51ec0f6f7b914769ce304d1f48021f30667c40e65dbec6b5659e180bf0c01c3149ad46748231e46fc49445ad17511a13ec2a7b  octokit.14.0.0.nupkg
+sha512  1f6279bcfa93ca9c13180dd7c7e5944d5351358b9cd3a360cbbf12f2dda508700cb9ffadeffd4dfe772a6ddb2c029e2c3473e655a3b660a644de51d67133268c  serilog.4.0.0.nupkg
+sha512  e6e3335a3019d18420018672c4ccdc9b293364785f24222ac5598fa80e6be592826b142ab29881f8d1a1a8a3f5016584c014aa4cf99deaaf4350a7ba3cb7897d  serilog.4.2.0.nupkg
+sha512  8f647fe61de431b0a0d40a7f90cceb950a3c2a9878422e0f5721186009b79210a80b3035e78061c935b2fa01a8865560b449314a2f51e352d3d96c30ef2b2cc2  serilog.4.3.0.nupkg
+sha512  17d3e78425c5886f2afdaa522325b6899836a00cfdc636cf0f9ae2d4552a1a04f5602ff5671912615079ab13262f5cb8f0836b5c56a66eafe5df6c1ea15d4286  serilog.formatting.compact.3.0.0.nupkg
+sha512  d75efbcc40013b84efe497015880384bab03ed6d287de45326d4674df061651e1ee2ed7ca9c24a0db418f82cd8ff2bdc18af9673698e75f7d69f6515b34ffdf4  serilog.formatting.compact.reader.4.0.0.nupkg
+sha512  f4474707a9bcd96d6e8faf3feb49dac71ce1c1349e3b1681dfcc5b21a9585f0377261a421b371b0d5e0e734149c504a18fe0efb8e0ea42dc798f039451461f08  serilog.sinks.console.6.1.1.nupkg
+sha512  6081f48413e3c04b47df1737af1b6b1d21dcb2d60c1fe7a866da6c14d702c50995fed33ea07058e975e5b925269e675dc340bd20a3a2a167b05e14ead43f5419  serilog.sinks.file.7.0.0.nupkg
+sha512  4e080196e9b20427d1b5abe23943d647c365611247cf571d3cf2575808be7294b9957050aed57fa34326ef8965bbb314e03944693216502d0eb990253dfc94f4  sharpziplib.1.4.2.nupkg
+sha512  712925fbacdfbd34c5d7c06bce5b2ae19c5062dcf4000aa57ec2c446b4b6cd6827c58153027e1c6090ec264f0997b347f4459995c88c21db094c4d9240ca95a5  skiasharp.3.119.4.nupkg
+sha512  f839cc35826b865ad45180427a16e2d7797be838192335aafcf3dcfda8b110ca04d7cf1aebf5f300c4adbf875454638d476fe8c44e9b32b388562bde0d558f72  skiasharp.nativeassets.linux.3.119.4.nupkg
+sha512  518871337537a3fa204530d70265b8fdcc81be29de8c8871b6a20526982372cc4f56e218e552e0c6cf3778fb8e05f341bbbb7f59e85317ec3810be6c7620640e  skiasharp.nativeassets.macos.3.119.4.nupkg
+sha512  7290a28edd9634635ad098cf839498d1ad5d437ef3ab66b22b6f4cb2616403d2e3d057bf0dc3d9653bce4133b49a3396f493db4da350ff8b8c1c115dd56e2851  skiasharp.nativeassets.webassembly.3.119.4.nupkg
+sha512  445bfd7c9305522e385110a672a43f15acbfb36b5c985c5af540db534f99ceb3a7ddf933a20587ee0527b14edf1b19cb9b167e781bea275ca2b3b77d9a0259cf  skiasharp.nativeassets.win32.3.119.4.nupkg
+sha512  80da6158e55b9bcf7e0b5e6379b9cf45a632914f037b53c5bf5609576e3cd7821f7861956b73d74470d2d0c2e56dd235a5ef4ca6ffe7e192b820dc2d023aaff2  system.buffers.4.5.1.nupkg
+sha512  f25b3ce31bd986050e746f80b507d51a978a67c162e76edc68a14eba7508599560b9ffd185529f0d6094aeed6224ce3ceaf4840b8d6458d3b8d1c5d18464a586  system.clientmodel.1.8.0.nupkg
+sha512  fc470605c33789909d2b7a624274ce90f9f79be19d6f82ab766518a4b8f8e503da03b9529ef30c5a21e2aded2095fb0449b866fad034d74d578c8bc5edee099a  system.codedom.9.0.0.nupkg
+sha512  f61b75329ba5d7c0e688aa9d110b2200c8934c3a1888f6b1b5f198baa7ab93f23835e8380853e8c046f257172b5060578ed86df26e5fe0ef34d8c4408a02c33f  system.collections.4.0.11.nupkg
+sha512  cff3a8ee7c56999d18e7bf2f8fc11456b1496770d7e8e32e50696079881e79464e1464fcf577da33c7c314cbc9cbafa6388a96eaec7935d3731279539d0189ec  system.collections.immutable.9.0.0.nupkg
+sha512  6967322bdd27202847cb1abbae943cdc16efb7fb7d9755fac90b64bce0da67eac99581d4315a528e2d185c86535f956571644255115d78463bebb0423b3b9e6b  system.composition.9.0.0.nupkg
+sha512  a18b90ce522f3b7d46c52953a3a34253e4672bd7556f59b5e7804d13b5469bd3d4c8933e46b390b2cf1c35b323fa221655ca7a5519f2265049dcc7f3628d7800  system.composition.attributedmodel.9.0.0.nupkg
+sha512  dde7e1c67ffb85023d90dcba33a514c16acc242cdd059678864612dcc531a97c86750dac2c2593a17d672e79eb45869f71d45230e6369da30f36544010a0c018  system.composition.convention.9.0.0.nupkg
+sha512  ccb3c66cc630eb2d86a0d0637283e7bd7b7bc1224cfea206d5f5360e8f240ce6c34d85871ba7c53a1ba5495897d08a768fea867ae0844aa12cc02446fb10efc0  system.composition.hosting.9.0.0.nupkg
+sha512  3fbefb6813c8c262ef2f443c98f03b4628a899f8ea2d36e95ffc732a993b61324b72f3c3313bd121f345a209c4a5f25844b69d07299a04853cd6f5b73336589c  system.composition.runtime.9.0.0.nupkg
+sha512  edbee6927e07d35e3d8cd283d6d651506da09a4b333733ba600195fb112cc5d7c853ee522e1c56458269aa6d732b328d773a4a516f77a3210519c4eea0dbea1a  system.composition.typedparts.9.0.0.nupkg
+sha512  44c01259771db3eb0a025fd6ea2b4533c86fabd6a16bc091a92bf69eb8dbf1351348c2e38e7f348752eba1bee49bebffd547e9514fcdafaede8008d98ec0a023  system.configuration.configurationmanager.9.0.0.nupkg
+sha512  02f4d0bf969eb1a876def21c1ffd75f8ed5f979aed9a1169f409e60a6e07016854e2154da5c0164fabaeaf6527a18d8e67282db1b69327a1b3581e9c0c742f58  system.diagnostics.debug.4.0.11.nupkg
+sha512  a2ec8352d6453a09003d89985338a82233319a0748fc4de3d6c22e01b917bf871314e8ac7f916f42b6f08b4282f3819424c8e42265db699aa54c7f4ce5d273d9  system.diagnostics.eventlog.9.0.0.nupkg
+sha512  c78935d32d6dd37d4a7ef5ebc2d21c967be90b93c6d2ea4217a54baf0152e852c80335d805337aeacc0f521c2be9cecc55d4708608b98f64b2e0fa62fd37651e  system.formats.nrbf.9.0.0.nupkg
+sha512  66bc21667f5f839bc711eda3b0463863d70e0ad86770fd5410e0123006d6f031755cf7220187fb7cefed69b3f4a9eab8f0868cae765cb1425c8bf60427f395e6  system.globalization.4.0.11.nupkg
+sha512  e01b432f3d715f3c88d5d7f3e7cc1ceee78caf99407a11c3306f9103aee78963f818417f14eec52f0096fa247900a31e53bd3226e06f0c0f93870db0b2b78331  system.io.4.1.0.nupkg
+sha512  5c8795291f34c2e0e5d390c8e07b9fc9eed34f80f509ad419b8cc93dcee6827a1dac2cb439f710d42d3403bb1ee7a74cbe0e3c708eb84cc0fe60a71997ea8e68  system.io.pipelines.9.0.0.nupkg
+sha512  e8c8e536c97b94ac3443c940b30dad43cf6e97dc7a8c3d989371048fe74e168606384f5e0143bdc0d86f7783bf9fdee8417964cb3a8a5d752713e90b125172dc  system.memory.4.5.5.nupkg
+sha512  af3fb83af544c2b75613816133b3fdee7f026236f9bf46348a841f9af23b2ec8abd9ab94fb37eac4a1f77bd0c4b226c10034f82eeadcc84343e0d0e196254cab  system.memory.data.8.0.1.nupkg
+sha512  81d46b509b3546b8d6dc9079a7cda162303aef1a1e14bbe1d127522168d388df2a13195b16dfd1b57c1560d73906e909fdff4e2b34104ba81a9336c97874ea1e  system.numerics.vectors.4.4.0.nupkg
+sha512  9c04ec0530f608aaf801837a791b33857e2ca6d2265a6049c01fd4e972825967e709cad3070f174829b7400f608e9a641d3afc3a45d4636d4c47dd43dd0657b3  system.numerics.vectors.4.5.0.nupkg
+sha512  feb92fa547943e5098ff6a985502a252c8f920a69765ccb6f924001807de980772105e408088183853524cc5835e8d3d256157f4707ec15d720b28b63308b74c  system.numerics.vectors.4.6.1.nupkg
+sha512  67143ef8f6fb1044830c70c66e9a2b4f1850f50df5dadfaa5177338362ea7b9e9fe4b0ba59cd4eac6e1c8db4e0c285c239e4c2b3ce61391618b411aaff45f7c2  system.reflection.4.1.0.nupkg
+sha512  8f3f98da6fc2a5d3ef76308d46282258960a16eb1d91f265c43c785797165f64ee6c031acf9099a4e0c10ff3f6fb6d12a56be6646e89dd462397e476620ef217  system.reflection.metadata.9.0.0.nupkg
+sha512  a2bd43027d9d9764a3c4f038b6e0c6f51c53c5e111747214ee05098cd7fc5a14fa0f4f19b076e6499a4fdab2a98063971cc8665dfdc24c33667dae1c483d83b4  system.reflection.metadataloadcontext.9.0.0.nupkg
+sha512  08ad6f78c5f68af95a47b0854b4ee4360c4bad6e83946c2e45eaa88b48d27d06618c6b7479bd813eb5f30a2db486590d17645e9c0e06a72dbe12ffd37730707e  system.reflection.primitives.4.0.1.nupkg
+sha512  d2c31fad6ddc489606a3396d79b127c31a125b05e3be938a149a64cd850c98c5d71e04f5576774d42118b0a3731d3d5f099944e9f74a35cb9cae081d8186aabe  system.resources.extensions.9.0.0.nupkg
+sha512  4b05eb68bb485846707c4fe3393f9616d3ffb6c5f62a121d81142ddf7d0241c931fe96d193b7bf02281a9368458e0764466766557cfa9709035dc76d8fdd7706  system.runtime.4.1.0.nupkg
+sha512  765d87d36a7b7415dee5b6cbd3a08ead9762915fbfacfad8a205a78d4a187cec6677da2407f7f7c2d1b55fe9f8c0257925c9b0bc193d402972c323979678baab  system.runtime.compilerservices.unsafe.4.5.3.nupkg
+sha512  d4057301be4ec4936f24b9ce003b5ec4d99681ab6d9b65d5393dd38d04cdec37784aaa12c1a8b50ac3767ed878dae425749490773fec01e734f93cf1045822b3  system.runtime.compilerservices.unsafe.6.0.0.nupkg
+sha512  966a943195b66118277a340075609676e951216d404478ac55196760f0b7b2bd9314bfbb38051204a1517c53097bd656e588e8ab1ec336ce264957956695848a  system.runtime.handles.4.0.1.nupkg
+sha512  e8511e6a4cd40f3c603df4ffbbf6a4aac4d10be79bcfd0249a9af90d55cf2a02543ad9b82e607a4665d58f28c7ce9bdb0f7f3ff9bc8ded8a252213916a771bd2  system.runtime.interopservices.4.1.0.nupkg
+sha512  287ebdda7d50947e352c62c28add71012c60f50124cbd558f0d383bfa83357f7941c55d54ef4432c9cacb0c19a3314bd59f217c899d22e0c5e23c3fcf9d74b8a  system.security.cryptography.pkcs.10.0.13.nupkg
+sha512  31b0606701dce4008b189dbc0bcfa0d855a2deb2ec83a3d3150d81db001955f81b6d1bfc30fad953e75c5704b478830006ba81c7b84bdf9a50e8241055ca6450  system.security.cryptography.pkcs.8.0.1.nupkg
+sha512  c29aa6cd562bdc1e0529c46b727036e95ccd7862b418d96cc79207e46305486f152882df0c1d81446a982b7559c5326af5f8da8ba03eb005d14170999245eabc  system.security.cryptography.pkcs.9.0.6.nupkg
+sha512  b3f3052bc06f82d7a3663e5af2a00f0d710606d5a4a455fdf2ac103ffc2a55af428080bb2eb287c4315d94de71e9a7c601bd195415462199427412e73b642367  system.security.cryptography.protecteddata.4.5.0.nupkg
+sha512  86f71767f211f8a5f163d942f52da2cf0e7f7c6628383251dabf64412bece6ffc75009c146e61864f26b1f3693d02783449cc89bc04725bd59af01d0e7d8f7b9  system.security.cryptography.protecteddata.8.0.0.nupkg
+sha512  31b739b355c12e37b437589da882d052a5a71bc4558fda7bb8ad75d32c595d3cd9ab708dee3682144c922b9da403e74f62d072cdc46d03f1549cae28fec8a74b  system.security.cryptography.protecteddata.9.0.0.nupkg
+sha512  3ce9e8bbff3e4cdd7922d941667dd27ab20000041e08005985bf8e7a2af29bc04607f4d59376148b7cc5476e806f1a6b455b74ea11402d8b5f53e6cd67e967bf  system.security.cryptography.protecteddata.9.0.6.nupkg
+sha512  11bc9f42b385c9f35366412d912283fbe6c5eb02f0a0a4f8906aeb5d5f250876aa2d0af03eec66f5c18e9d7cd7c42039cfb9990fa0b9c2661224ffd67735e1e5  system.security.cryptography.xml.10.0.13.nupkg
+sha512  f974335143f36b318abf040ed535887f28089d749b1fa55056345df5243dfbd56d27b74c6e4d87a737fdbb8e699c5291bd25f1e5db4700bb00bf53330c7e3e9a  system.text.encoding.4.0.11.nupkg
+sha512  485abfaeb1f9dac307249b2d84375a7d63c4bb175109107ba59e3ab6b476c52a62d677ca3c06f0e9a999afd5bf2f21d396a4b4d534563bb9da8d1b8ed6fc458a  system.text.encoding.codepages.7.0.0.nupkg
+sha512  05c0dd1bbcfcedb6fc6c5f311c41920a4775f8a28a61ca246b6c65ad8afd9b04881d3357880af000ac056fd121fc5c3ec0b56d6fd607e0c27e7a639157c85e3e  system.threading.4.0.11.nupkg
+sha512  5d79a97496f25426a05a0ddb19f506353c4aa7810aff70b806df295e12956192b01cf8de1cf3a0d2edb076a1c5b288d4e2ee22f4a0720094f2cea2c232ac2952  system.threading.channels.7.0.0.nupkg
+sha512  fb66c496a5b4c88c5cb6e9d7b7d220e10f2fc0aed181420390f12f8d9986a1bd2829e9f1bf080bb6361cd8b8b4ffc9b622288dfa42124859e1be1e981b5cfa7b  system.threading.tasks.4.0.11.nupkg
+sha512  68052086e77d3c7198737a3da163d67740b7c44f93250c39659b3bf21b6547a9abf64cbf40481f5c78f24361af3aaf47d52d188b371554a0928a7f7665c1fc14  system.threading.tasks.extensions.4.5.4.nupkg
+sha512  9ee52992ea7615b0785dfeb69f058046d9b5c10e39edf13247d2af2ec0b30528f5c904ed2aeaa6952830fdee9a8b00770a25040146d9d48804bf36bf9b6498c4  system.threading.thread.4.0.0.nupkg
+sha512  f102fb418c3afe5ec0cc5d0336b9ac6517af6f30603ab5f925a7b3622544c419bb935d1e55901147fff5a113874e55491534d5553411fb4ea198e6550c0421df  yamldotnet.16.3.0.nupkg
diff --git a/package/dotnet/avalonia-src/avalonia-src.mk b/package/dotnet/avalonia-src/avalonia-src.mk
new file mode 100644
index 0000000000..1c01d02838
--- /dev/null
+++ b/package/dotnet/avalonia-src/avalonia-src.mk
@@ -0,0 +1,302 @@
+################################################################################
+#
+# avalonia-src
+#
+################################################################################
+
+# Keep in sync with avalonia-bin
+AVALONIA_SRC_VERSION = 12.2.1
+AVALONIA_SRC_SITE = $(call github,AvaloniaUI,Avalonia,$(AVALONIA_SRC_VERSION))
+AVALONIA_SRC_LICENSE = MIT, BSD-3-Clause (Skia), Old-MIT (HarfBuzz), \
+	OFL-1.1 (Inter font), others
+AVALONIA_SRC_LICENSE_FILES = licence.md LICENSE.txt THIRD-PARTY-NOTICES.txt
+AVALONIA_SRC_INSTALL_STAGING = YES
+AVALONIA_SRC_PROVIDES = avalonia
+AVALONIA_SRC_DEPENDENCIES = host-dotnet-sdk-bin
+
+# Git submodules, not part of the source archive
+AVALONIA_SRC_XAMLX_VERSION = f28a1415b91e1161e78f3caeee4705ba38e4f730
+AVALONIA_SRC_XAMLX_SOURCE = XamlX-$(AVALONIA_SRC_XAMLX_VERSION).tar.gz
+AVALONIA_SRC_DBUS_VERSION = cada3ecfc153a9efbc8d64f530136d737c1a7eec
+AVALONIA_SRC_DBUS_SOURCE = Avalonia.DBus-$(AVALONIA_SRC_DBUS_VERSION).tar.gz
+
+# NuGet packages only needed by the build, as name/version, in addition
+# to AVALONIA_RUNTIME_NUGET_PACKAGES. They are all downloaded (and
+# checked) by Buildroot, so that the build doesn't need the network. To
+# update the list, build without the NuGet.Config override and look at the
+# packages in the NUGET_PACKAGES directory.
+AVALONIA_SRC_NUGET_PACKAGES = \
+	azure.core/1.46.2 \
+	azure.core/1.50.0 \
+	azure.identity/1.17.1 \
+	azure.security.keyvault.certificates/4.8.0 \
+	azure.security.keyvault.keys/4.8.0 \
+	azure.security.keyvault.secrets/4.8.0 \
+	dotnet-ilrepack/2.0.44 \
+	glob/1.1.9 \
+	humanizer.core/2.14.1 \
+	jetbrains.annotations/2025.2.2 \
+	matkoch.microsoft.visualstudio.solutionpersistence/1.0.61 \
+	microsoft.applicationinsights/2.23.0 \
+	microsoft.aspnetcore.app.ref/10.0.16 \
+	microsoft.aspnetcore.app.ref/8.0.34 \
+	microsoft.bcl.asyncinterfaces/8.0.0 \
+	microsoft.bcl.asyncinterfaces/9.0.0 \
+	microsoft.build/18.0.2 \
+	microsoft.build.framework/15.1.548 \
+	microsoft.build.framework/18.0.2 \
+	microsoft.build.locator/1.7.8 \
+	microsoft.build.tasks.core/18.0.2 \
+	microsoft.build.utilities.core/18.0.2 \
+	microsoft.codeanalysis.analyzers/3.11.0 \
+	microsoft.codeanalysis.common/4.14.0 \
+	microsoft.codeanalysis.csharp/4.14.0 \
+	microsoft.codeanalysis.visualbasic/4.14.0 \
+	microsoft.codeanalysis.workspaces.common/4.14.0 \
+	microsoft.extensions.dependencyinjection.abstractions/8.0.2 \
+	microsoft.extensions.dependencymodel/10.0.0 \
+	microsoft.extensions.logging.abstractions/8.0.3 \
+	microsoft.identity.client/4.78.0 \
+	microsoft.identity.client.extensions.msal/4.78.0 \
+	microsoft.identitymodel.abstractions/8.14.0 \
+	microsoft.netcore.app.ref/10.0.16 \
+	microsoft.netcore.app.ref/8.0.34 \
+	microsoft.netcore.platforms/1.0.1 \
+	microsoft.netcore.platforms/1.1.0 \
+	microsoft.netcore.targets/1.0.1 \
+	microsoft.net.illink.tasks/10.0.16 \
+	microsoft.net.illink.tasks/8.0.34 \
+	microsoft.net.stringtools/18.0.2 \
+	mono.cecil/0.11.6 \
+	namotion.reflection/3.4.3 \
+	netstandard.library/2.0.3 \
+	newtonsoft.json/13.0.3 \
+	newtonsoft.json/13.0.4 \
+	njsonschema/11.5.2 \
+	njsonschema.annotations/11.5.2 \
+	njsonschema.newtonsoftjson/11.5.2 \
+	nuget.common/7.9.0 \
+	nuget.configuration/7.9.0 \
+	nuget.frameworks/7.9.0 \
+	nuget.packaging/6.12.1 \
+	nuget.packaging/7.9.0 \
+	nuget.protocol/7.9.0 \
+	nuget.versioning/7.9.0 \
+	nuke.build/10.1.0 \
+	nuke.build.shared/10.1.0 \
+	nuke.common/10.1.0 \
+	nuke.projectmodel/10.1.0 \
+	nuke.solutionmodel/10.1.0 \
+	nuke.tooling/10.1.0 \
+	nuke.utilities/10.1.0 \
+	nuke.utilities.io.compression/10.1.0 \
+	nuke.utilities.io.globbing/10.1.0 \
+	nuke.utilities.net/10.1.0 \
+	nuke.utilities.text.json/10.1.0 \
+	nuke.utilities.text.yaml/10.1.0 \
+	numerge/1.0.0 \
+	octokit/14.0.0 \
+	serilog/4.0.0 \
+	serilog/4.2.0 \
+	serilog/4.3.0 \
+	serilog.formatting.compact/3.0.0 \
+	serilog.formatting.compact.reader/4.0.0 \
+	serilog.sinks.console/6.1.1 \
+	serilog.sinks.file/7.0.0 \
+	sharpziplib/1.4.2 \
+	system.buffers/4.5.1 \
+	system.clientmodel/1.8.0 \
+	system.codedom/9.0.0 \
+	system.collections/4.0.11 \
+	system.collections.immutable/9.0.0 \
+	system.composition/9.0.0 \
+	system.composition.attributedmodel/9.0.0 \
+	system.composition.convention/9.0.0 \
+	system.composition.hosting/9.0.0 \
+	system.composition.runtime/9.0.0 \
+	system.composition.typedparts/9.0.0 \
+	system.configuration.configurationmanager/9.0.0 \
+	system.diagnostics.debug/4.0.11 \
+	system.diagnostics.eventlog/9.0.0 \
+	system.formats.nrbf/9.0.0 \
+	system.globalization/4.0.11 \
+	system.io/4.1.0 \
+	system.io.pipelines/9.0.0 \
+	system.memory/4.5.5 \
+	system.memory.data/8.0.1 \
+	system.numerics.vectors/4.4.0 \
+	system.numerics.vectors/4.5.0 \
+	system.numerics.vectors/4.6.1 \
+	system.reflection/4.1.0 \
+	system.reflection.metadata/9.0.0 \
+	system.reflection.metadataloadcontext/9.0.0 \
+	system.reflection.primitives/4.0.1 \
+	system.resources.extensions/9.0.0 \
+	system.runtime/4.1.0 \
+	system.runtime.compilerservices.unsafe/4.5.3 \
+	system.runtime.compilerservices.unsafe/6.0.0 \
+	system.runtime.handles/4.0.1 \
+	system.runtime.interopservices/4.1.0 \
+	system.security.cryptography.pkcs/10.0.13 \
+	system.security.cryptography.pkcs/8.0.1 \
+	system.security.cryptography.pkcs/9.0.6 \
+	system.security.cryptography.protecteddata/4.5.0 \
+	system.security.cryptography.protecteddata/8.0.0 \
+	system.security.cryptography.protecteddata/9.0.0 \
+	system.security.cryptography.protecteddata/9.0.6 \
+	system.security.cryptography.xml/10.0.13 \
+	system.text.encoding/4.0.11 \
+	system.text.encoding.codepages/7.0.0 \
+	system.threading/4.0.11 \
+	system.threading.channels/7.0.0 \
+	system.threading.tasks/4.0.11 \
+	system.threading.tasks.extensions/4.5.4 \
+	system.threading.thread/4.0.0 \
+	yamldotnet/16.3.0
+
+AVALONIA_SRC_EXTRA_DOWNLOADS = \
+	$(call github,kekekeks,XamlX,$(AVALONIA_SRC_XAMLX_VERSION))/$(AVALONIA_SRC_XAMLX_SOURCE) \
+	$(call github,AvaloniaUI,Avalonia.DBus,$(AVALONIA_SRC_DBUS_VERSION))/$(AVALONIA_SRC_DBUS_SOURCE) \
+	$(call AVALONIA_NUGET_URLS,$(AVALONIA_SRC_NUGET_PACKAGES)) \
+	$(call AVALONIA_NUGET_URLS,$(AVALONIA_RUNTIME_NUGET_PACKAGES))
+
+define AVALONIA_SRC_EXTRACT_SUBMODULES
+	$(foreach m,XAMLX:XamlX DBUS:Avalonia.DBus,
+		mkdir -p $(@D)/external/$(lastword $(subst :, ,$(m)))
+		$(call suitable-extractor,$(AVALONIA_SRC_$(firstword $(subst :, ,$(m)))_SOURCE)) \
+			$(AVALONIA_SRC_DL_DIR)/$(AVALONIA_SRC_$(firstword $(subst :, ,$(m)))_SOURCE) | \
+			$(TAR) --strip-components=1 \
+				-C $(@D)/external/$(lastword $(subst :, ,$(m))) $(TAR_OPTIONS) -
+	)
+	$(call AVALONIA_EXTRACT_SKIASHARP_LICENSES,AVALONIA_SRC)
+endef
+AVALONIA_SRC_POST_EXTRACT_HOOKS += AVALONIA_SRC_EXTRACT_SUBMODULES
+
+# - use the host .NET SDK, and only the NuGet packages downloaded by
+#   Buildroot: restoring any other package fails
+# - only merge the Avalonia package, the Windows ones are not built
+# - don't download the tools of the build script that are not used
+#   (API compatibility and SBOM)
+define AVALONIA_SRC_CONFIGURE_CMDS
+	$(SED) '/"sdk": {/,/}/s/"version": "[^"]*"/"version": "$(DOTNET_SDK_VERSION)"/' \
+		$(@D)/global.json
+	cp $(AVALONIA_SRC_PKGDIR)/numerge.json $(@D)/nukebuild/numerge.json
+	$(SED) '/<PackageDownload Include="\(CycloneDX\|Microsoft\.DotNet\.ApiCompat\.Tool\|Microsoft\.DotNet\.ApiDiff\.Tool\)"/d' \
+		$(@D)/nukebuild/_build.csproj
+	rm -rf $(@D)/buildroot-nuget
+	mkdir -p $(@D)/buildroot-nuget
+	cp $(foreach f,$(call AVALONIA_NUGET_FILES,$(AVALONIA_SRC_NUGET_PACKAGES) \
+			$(AVALONIA_RUNTIME_NUGET_PACKAGES)),\
+		$(AVALONIA_SRC_DL_DIR)/$(f)) \
+		$(@D)/buildroot-nuget/
+	printf '%s\n' \
+		'<?xml version="1.0" encoding="utf-8"?>' \
+		'<configuration>' \
+		'<packageSources>' \
+		'<clear />' \
+		'<add key="buildroot" value="$(@D)/buildroot-nuget" />' \
+		'</packageSources>' \
+		'</configuration>' \
+		> $(@D)/NuGet.Config
+endef
+
+AVALONIA_SRC_DOTNET_ENV = \
+	$(HOST_DOTNET_SDK_BIN_ENV) \
+	AVALONIA_TELEMETRY_OPTOUT=1 \
+	DOTNET_CLI_HOME=$(@D)/buildroot-home \
+	NUGET_PACKAGES=$(@D)/buildroot-packages
+
+AVALONIA_SRC_DOTNET = \
+	cd $(@D) && $(AVALONIA_SRC_DOTNET_ENV) $(HOST_DIR)/bin/dotnet
+
+# - EnableSourceLink, EnableSourceControlManagerQueries: the source is
+#   not a Git repository
+# - NuGetAudit: needs the network
+# - UseAppHost: the native launchers of the tools are not needed
+AVALONIA_SRC_DOTNET_OPTS = \
+	-maxcpucount:$(PARALLEL_JOBS) \
+	-nodeReuse:false \
+	-verbosity:minimal \
+	-p:EnableSourceControlManagerQueries=false \
+	-p:EnableSourceLink=false \
+	-p:NuGetAudit=false \
+	-p:UseAppHost=false
+
+AVALONIA_SRC_INTERMEDIATE = $(@D)/build-intermediate/nuget
+
+# Projects packed after building the Avalonia package, that builds them,
+# and merged in it
+AVALONIA_SRC_MERGED_PROJECTS = \
+	src/Avalonia.Base/Avalonia.Base.csproj \
+	src/Avalonia.Build.Tasks/Avalonia.Build.Tasks.csproj \
+	src/Avalonia.Controls/Avalonia.Controls.csproj \
+	src/Avalonia.DesignerSupport/Avalonia.DesignerSupport.csproj \
+	src/Avalonia.Dialogs/Avalonia.Dialogs.csproj \
+	src/Avalonia.Metal/Avalonia.Metal.csproj \
+	src/Avalonia.MicroCom/Avalonia.MicroCom.csproj \
+	src/Avalonia.OpenGL/Avalonia.OpenGL.csproj \
+	src/Avalonia.Vulkan/Avalonia.Vulkan.csproj \
+	src/Markup/Avalonia.Markup/Avalonia.Markup.csproj \
+	src/Markup/Avalonia.Markup.Xaml/Avalonia.Markup.Xaml.csproj \
+	src/tools/Avalonia.Analyzers.CodeFixes.CSharp/Avalonia.Analyzers.CodeFixes.CSharp.csproj \
+	src/tools/Avalonia.Analyzers.CSharp/Avalonia.Analyzers.CSharp.csproj \
+	src/tools/Avalonia.Analyzers.VisualBasic/Avalonia.Analyzers.VisualBasic.csproj \
+	src/tools/Avalonia.Generators/Avalonia.Generators.csproj
+
+# The other packages needed to build an application
+AVALONIA_SRC_PROJECTS = \
+	src/Avalonia.Fonts.Inter/Avalonia.Fonts.Inter.csproj \
+	src/Avalonia.Remote.Protocol/Avalonia.Remote.Protocol.csproj \
+	src/Avalonia.Themes.Fluent/Avalonia.Themes.Fluent.csproj \
+	src/HarfBuzz/Avalonia.HarfBuzz/Avalonia.HarfBuzz.csproj \
+	src/Linux/Avalonia.LinuxFramebuffer/Avalonia.LinuxFramebuffer.csproj \
+	src/Skia/Avalonia.Skia/Avalonia.Skia.csproj
+
+# Like the build script of Avalonia (nukebuild), the projects are first
+# packed in intermediate packages, then the build script merges them in
+# the Avalonia package, merges the dependencies of its MSBuild tasks
+# assembly in it, and generates its reference assemblies.
+# - the designer host application is built when packing Avalonia, but
+#   not restored
+# - the merged projects are packed without building them again: packing
+#   Avalonia.DesignerSupport alone would also build the web application
+#   of the HTML previewer, which needs Bun, and is not used on the
+#   target
+# - the build script targets an older .NET version
+define AVALONIA_SRC_BUILD_CMDS
+	rm -rf $(AVALONIA_SRC_INTERMEDIATE) $(@D)/artifacts/nuget
+	$(AVALONIA_SRC_DOTNET) restore $(AVALONIA_SRC_DOTNET_OPTS) \
+		src/tools/Avalonia.Designer.HostApp/Avalonia.Designer.HostApp.csproj
+	$(AVALONIA_SRC_DOTNET) pack -c Release $(AVALONIA_SRC_DOTNET_OPTS) \
+		-o $(AVALONIA_SRC_INTERMEDIATE) packages/Avalonia/Avalonia.csproj
+	$(foreach p,$(AVALONIA_SRC_MERGED_PROJECTS),
+		$(AVALONIA_SRC_DOTNET) pack -c Release $(AVALONIA_SRC_DOTNET_OPTS) \
+			--no-build -o $(AVALONIA_SRC_INTERMEDIATE) $(p)
+	)
+	$(foreach p,$(AVALONIA_SRC_PROJECTS),
+		$(AVALONIA_SRC_DOTNET) pack -c Release $(AVALONIA_SRC_DOTNET_OPTS) \
+			-o $(AVALONIA_SRC_INTERMEDIATE) $(p)
+	)
+	$(AVALONIA_SRC_DOTNET) build $(AVALONIA_SRC_DOTNET_OPTS) \
+		nukebuild/_build.csproj
+	cd $(@D) && $(AVALONIA_SRC_DOTNET_ENV) DOTNET_ROLL_FORWARD=Major \
+		$(HOST_DIR)/bin/dotnet nukebuild/bin/Debug/_build.dll \
+		CreateNugetPackages --skip --configuration Release \
+		--force-nuget-version $(AVALONIA_SRC_VERSION)
+endef
+
+define AVALONIA_SRC_INSTALL_STAGING_CMDS
+	mkdir -p $(STAGING_DIR)/usr/share/dotnet/nuget
+	$(INSTALL) -m 0644 $(@D)/artifacts/nuget/*.nupkg \
+		$(STAGING_DIR)/usr/share/dotnet/nuget/
+	$(foreach f,$(call AVALONIA_NUGET_FILES,$(AVALONIA_RUNTIME_NUGET_PACKAGES)),\
+		$(INSTALL) -m 0644 $(AVALONIA_SRC_DL_DIR)/$(f) \
+			$(STAGING_DIR)/usr/share/dotnet/nuget/$(f)
+	)
+endef
+
+define AVALONIA_SRC_INSTALL_TARGET_CMDS
+	$(AVALONIA_INSTALL_MUSL_LIBC_LINK)
+endef
+
+$(eval $(generic-package))
diff --git a/package/dotnet/avalonia-src/numerge.json b/package/dotnet/avalonia-src/numerge.json
new file mode 100644
index 0000000000..2d0f2c150b
--- /dev/null
+++ b/package/dotnet/avalonia-src/numerge.json
@@ -0,0 +1,38 @@
+{
+  "Packages":
+  [
+    {
+      "Id": "Avalonia",
+      "MergeAll": true,
+      "Exclude": ["Avalonia.Remote.Protocol"],
+      "IncomingIncludeAssetsOverride": "",
+      "Merge": [
+        {
+          "Id": "Avalonia.Build.Tasks",
+          "IgnoreMissingFrameworkBinaries": true,
+          "DoNotMergeDependencies": true
+        },
+        {
+          "Id": "Avalonia.Generators",
+          "IgnoreMissingFrameworkBinaries": true,
+          "DoNotMergeDependencies": true
+        },
+        {
+          "Id": "Avalonia.Analyzers.CSharp",
+          "IgnoreMissingFrameworkBinaries": true,
+          "DoNotMergeDependencies": true
+        },
+        {
+          "Id": "Avalonia.Analyzers.VisualBasic",
+          "IgnoreMissingFrameworkBinaries": true,
+          "DoNotMergeDependencies": true
+        },
+        {
+          "Id": "Avalonia.Analyzers.CodeFixes.CSharp",
+          "IgnoreMissingFrameworkBinaries": true,
+          "DoNotMergeDependencies": true
+        }
+      ]
+    }
+  ]
+}
diff --git a/package/dotnet/avalonia/Config.in b/package/dotnet/avalonia/Config.in
index 39e3d35df9..f887aca04f 100644
--- a/package/dotnet/avalonia/Config.in
+++ b/package/dotnet/avalonia/Config.in
@@ -2,9 +2,6 @@ config BR2_PACKAGE_AVALONIA
 	bool "avalonia"
 	depends on BR2_PACKAGE_DOTNET_RUNTIME
 	depends on BR2_PACKAGE_HOST_DOTNET_SDK_BIN_HOST_ARCH_SUPPORTS
-	# mmap() offset of the wrong size on 32-bit musl, fixed by
-	# https://github.com/AvaloniaUI/Avalonia/pull/23135
-	depends on !(BR2_arm && BR2_TOOLCHAIN_USES_MUSL)
 	select BR2_PACKAGE_FONTCONFIG # libSkiaSharp.so
 	help
 	  Avalonia is a cross-platform UI framework for .NET. On
@@ -33,11 +30,35 @@ config BR2_PACKAGE_AVALONIA
 
 if BR2_PACKAGE_AVALONIA
 
-# The pre-built NuGet packages are the only provider
+choice
+	prompt "avalonia variant"
+	help
+	  Select the Avalonia provider.
+
 config BR2_PACKAGE_AVALONIA_BIN
-	bool
-	default y
+	bool "pre-built"
+	# mmap() offset of the wrong size on 32-bit musl, fixed by
+	# https://github.com/AvaloniaUI/Avalonia/pull/23135
+	depends on !(BR2_arm && BR2_TOOLCHAIN_USES_MUSL)
+	select BR2_PACKAGE_HAS_AVALONIA
+	help
+	  Use the pre-built NuGet packages of Avalonia.
+
+config BR2_PACKAGE_AVALONIA_SRC
+	bool "built from source"
 	select BR2_PACKAGE_HAS_AVALONIA
+	help
+	  Build the NuGet packages of Avalonia from source, with the
+	  pre-built .NET SDK provided by Microsoft.
+
+	  The Skia and HarfBuzz libraries, and their .NET bindings
+	  (SkiaSharp, HarfBuzzSharp), are taken from the pre-built
+	  NuGet packages.
+
+comment "pre-built needs a glibc toolchain on ARM"
+	depends on BR2_arm && BR2_TOOLCHAIN_USES_MUSL
+
+endchoice
 
 config BR2_PACKAGE_HAS_AVALONIA
 	bool
@@ -45,9 +66,6 @@ config BR2_PACKAGE_HAS_AVALONIA
 config BR2_PACKAGE_PROVIDES_AVALONIA
 	string
 	default "avalonia-bin" if BR2_PACKAGE_AVALONIA_BIN
+	default "avalonia-src" if BR2_PACKAGE_AVALONIA_SRC
 
 endif
-
-comment "avalonia needs a glibc toolchain on ARM"
-	depends on BR2_PACKAGE_DOTNET_RUNTIME
-	depends on BR2_arm && BR2_TOOLCHAIN_USES_MUSL
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
